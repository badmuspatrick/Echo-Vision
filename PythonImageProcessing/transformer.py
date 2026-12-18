import torch
from torch import nn
from torch.utils.data import DataLoader
from torchvision import datasets, transforms
import torch.optim as optim

device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

# Set path to training and test data
import os

# Point these at your own copy of the flower photos dataset.
train_dir = os.environ.get("TRAIN_DIR", "flower_photos/Train")
test_dir = os.environ.get("TEST_DIR", "flower_photos/Test")

NUM_WORKERS = 0

BATCH_SIZE = 32


def create_dataloader(
        train_dir: str,
        test_dir: str,
        transform: transforms.Compose,
        batch_size: int,
        num_workers: int = NUM_WORKERS
):
    # Use image folder to create the dataset
    train_data = datasets.ImageFolder(train_dir, transform=transform)
    test_data = datasets.ImageFolder(test_dir, transform=transform)

    # Get class name
    class_names = train_data.classes

    train_dataLoader = DataLoader(
        train_data,
        batch_size=batch_size,
        shuffle=True,
        num_workers=num_workers,
        pin_memory=True
    )

    test_dataLoader = DataLoader(
        test_data,
        batch_size=batch_size,
        shuffle=False,
        num_workers=num_workers,
        pin_memory=True
    )

    return test_dataLoader, train_dataLoader, class_names


IMG_SIZE = 224

# Create transform pipeline manually
annual_transform = transforms.Compose(
    [
        transforms.Resize((IMG_SIZE, IMG_SIZE)),
        transforms.ToTensor(),
    ]
)

# print("Manually created transform:  ", {annual_transform})

train_dataLoader, test_dataLoader, class_names = create_dataloader(
    train_dir=train_dir,
    test_dir=test_dir,
    transform=annual_transform,
    batch_size=BATCH_SIZE
)

# print(train_dataLoader, test_dataLoader, class_names)

# Visualize to see if the image was loaded properly
image_batch, label_batch = next(iter(train_dataLoader))

image, label = image_batch[0], label_batch[0]


# print(image.shape, label)
#
#
# plt.imshow(image.permute(1, 2, 0))
# plt.title(class_names[label])
# plt.axis(False)


class PatchEmbeddings(nn.Module):
    """
    Turns a 2D input image into 1D sequence learnable vector.

    Args:
         in_channel(int): Number of color channels for the input image: default is 3
         patch_size(int): Size of patches to convert images to: Default is 16
         embedding_dims(int): Size of embedding to turn image into: 16 * 16 * 3 = 768
    """

    # Initialize the parameters
    def __init__(self,
                 in_channels: int = 3,
                 patch_size: int = 16,
                 embeddings_dim: int = 768):
        super().__init__()

        self.patcher = nn.Conv2d(in_channels=in_channels,
                                 stride=patch_size,
                                 out_channels=embeddings_dim,
                                 kernel_size=patch_size,
                                 padding=0
                                 )
        self.flatten = nn.Flatten(start_dim=2,
                                  end_dim=3
                                  )

    def forward(self, x):
        # check that the image is in correct format
        image_resolution = x.shape[-1]
        assert image_resolution % 16 == 0, f"Input Image_Size must be divisible by patch size: {image_resolution}"

        x_patched = self.patcher(x)
        x_flattened = self.flatten(x_patched)

        # Return the output in the correct format
        return x_flattened.permute(0, 2, 1)


# Positional embeddings begin
patchify = PatchEmbeddings(in_channels=3, patch_size=16, embeddings_dim=768)
height, width = image.shape[1], image.shape[2]
x = image.unsqueeze(0)

patch_embedding = patchify(x)

# Create the class embedding tokens
batch_size = patch_embedding.shape[0]
embedding_dim = patch_embedding.shape[-1]
class_token = nn.Parameter(torch.ones(batch_size, 1, embedding_dim), requires_grad=True)
print(f"Class token embedding shape: {class_token.shape}")

# attach the class embeddings to the patch embeddings
patch_embedding_class_token = torch.cat((class_token, patch_embedding), dim=1)
print(f"Patch embedding with class token shape: {patch_embedding_class_token.shape}")

# Create the position embedding
number_of_patches = int((height * width) / 16 ** 2)
position_embedding = nn.Parameter(torch.ones(1, number_of_patches + 1, embedding_dim),
                                  requires_grad=True)  # this grad makes sure it is learnable

# Add the positional embedding with the class token embedding
patch_and_position_embedding = patch_embedding_class_token + position_embedding


class MultiHeadSelfAttentionBlock(nn.Module):
    """
    Creates multi head self attention block: nn for short
    """

    def __init__(self,
                 embedding_dim: int = 786,
                 num_head: int = 12,
                 attn_dropout: float = 0):
        super().__init__()

        self.layer_norm = nn.LayerNorm(normalized_shape=embedding_dim)

        self.multihead_atten = nn.MultiheadAttention(embed_dim=embedding_dim,
                                                     num_heads=num_head,
                                                     dropout=attn_dropout,
                                                     batch_first=True)

    def forward(self, x):
        x = self.layer_norm(x)
        attn_output, _ = self.multihead_atten(query=x,  # query embeddings
                                              key=x,  # Key embedding
                                              value=x,  # value embedding
                                              need_weight=False)  # do i need the weight here or just the layer output

        return attn_output


class MLPBlock(nn.Module):

    def __init__(self,
                 embedding_dim: int = 768,
                 mlp_size: int = 3072,
                 dropout: float = 0.1):
        super().__init__()

        # Create the norm layer here too
        self.layer_norm = nn.LayerNorm(normalized_shape=embedding_dim)

        # create the multilayer perceptron layer
        self.mlp = nn.Sequential(
            nn.Linear(
                in_features=embedding_dim,
                out_features=mlp_size
            ),
            nn.GELU(),
            nn.Dropout(p=dropout),
            nn.Linear(
                in_features=mlp_size,
                out_features=embedding_dim,
            ),
            nn.Dropout(p=dropout)
        )

    def forward(self, x):
        y = self.layer_norm(x)
        m = self.mlp(y)

        return m


class TransformerEncoder(nn.Module):
    def __init__(self,
                 embedding_dim: int = 768,
                 nums_head: int = 12,
                 mlp_size: int = 3072,
                 mlp_dropout: float = 0.1,
                 attn_dropout: float = 0.0):
        super().__init__()

        # Create the MSA block
        self.msa_block = MultiHeadSelfAttentionBlock(embedding_dim=embedding_dim, num_head=nums_head,
                                                     attn_dropout=attn_dropout)
        # Create the MLP block
        self.mlp_block = MLPBlock(embedding_dim=embedding_dim, mlp_size=mlp_size, dropout=mlp_dropout)

    def forward(self, x):
        x = self.msa_block(x) + x
        x = self.mlp_block(x) + x

        return x


class Vit(nn.Module):

    def __init__(self,
                 img_size: int = 224,
                 in_channels: int = 3,
                 patch_size: int = 16,
                 num_transformer_layers: int = 12,
                 embedding_dims: int = 768,
                 mlp_size: int = 3072,
                 num_head: int = 12,
                 attn_dropout: float = 0.0,
                 mlp_dropout: float = 0.1,
                 embedding_dropout: float = 0.1,
                 num_classes: int = 1000):
        super().__init__()

        assert img_size % img_size == 0, f"Image must be divisible by patch size, image size: {img_size}, " \
                                         f"patch size: {patch_size}"

        # Claculate the number of patches
        self.num_patches = (img_size * img_size) // patch_size ** 2

        # create the class embedding
        self.class_embedding = nn.Parameter(torch.randn(1, 1, embedding_dims),
                                            requires_grad=True)  # this makes it a learnable class embedding

        # Create position embedding
        self.position_embedding = nn.Parameter(data=torch.randn(1, self.num_patches + 1, embedding_dims),
                                               requires_grad=True)

        # Create embedding dropout value
        self.embedding_dropout = nn.Dropout(p=embedding_dropout)

        # create patch embedding layer
        self.patch_embedding = PatchEmbeddings(
            in_channels=in_channels, patch_size=patch_size, embeddings_dim=embedding_dims
        )

        # Create the transformer encoder block (it is best to stack the block using sequential)
        self.transformer_encoder = nn.Sequential(*[TransformerEncoder(embedding_dim=embedding_dims,
                                                                      nums_head=num_head,
                                                                      mlp_size=mlp_size,
                                                                      mlp_dropout=mlp_dropout)
                                                   for _ in range(num_transformer_layers)])

        self.classifier = nn.Sequential(
            nn.LayerNorm(normalized_shape=embedding_dims),
            nn.Linear(in_features=embedding_dims, out_features=num_classes)
        )

    def forward(self, x):
        # get the batch size
        batch_size = x.shape[0]

        class_token = self.class_embedding.expand(batch_size, -1, -1)

        # Create patch embedding
        x = self.patch_embedding(x)

        # join the class and patch embedding
        x = torch.cat((class_token, x), dim=1)

        # Add position embedding
        x = self.position_embedding + x

        # Run embedding dropout
        x = self.embedding_dropout(x)

        # pass the patches through transformer encoder
        x = self.transformer_encoder(x)

        # determine the classification
        x = self.classifier(x[:, 0])

        return x


vit = Vit(num_classes=len(class_names))

optimizer = optim.Adam(params=Vit.parameters(), lr=3e-3, betas=(0.9, 0.999), weight_decay=0.3)

loss_funct = torch.nn.CrossEntropyLoss()

for epoch in range(10):  # epochs=10
    vit.train()  # Set the model to training mode
    train_loss, train_correct, train_total = 0, 0, 0

    for data, targets in train_dataLoader:
        data, targets = data.to(device), targets.to(device)

        # Forward pass
        outputs = vit(data)
        loss = loss_funct(outputs, targets)

        # Backward pass and optimization
        optimizer.zero_grad()
        loss.backward()
        optimizer.step()

        # Update training loss and accuracy counters
        train_loss += loss.item()
        _, predicted = outputs.max(1)
        train_total += targets.size(0)
        train_correct += predicted.eq(targets).sum().item()

    # Validation Loop
    vit.eval()  # Set the model to evaluation mode
    test_loss, test_correct, test_total = 0, 0, 0
    with torch.no_grad():  # No gradients needed for validation
        for data, targets in test_dataLoader:
            data, targets = data.to(device), targets.to(device)

            # Forward pass
            outputs = vit(data)
            loss = loss_funct(outputs, targets)

            # Update test loss and accuracy counters
            test_loss += loss.item()
            _, predicted = outputs.max(1)
            test_total += targets.size(0)
            test_correct += predicted.eq(targets).sum().item()

    # Print statistics after each epoch
    print(f'Epoch {epoch + 1}:')
    print(f'Training Loss: {train_loss / len(train_dataLoader):.4f}, '
          f'Training Accuracy: {100. * train_correct / train_total:.2f}%')
    print(f'Test Loss: {test_loss / len(test_dataLoader):.4f}, '
          f'Test Accuracy: {100. * test_correct / test_total:.2f}%')


