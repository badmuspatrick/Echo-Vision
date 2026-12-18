import base64
import os
from urllib import response
from flask import Flask, request, jsonify;
from PIL import Image
import werkzeug
import openai as oa
from werkzeug.utils import secure_filename
import uuid
import cv2  # We're using OpenCV to read video, to install !pip install opencv-python
import base64
from PIL import Image
from torchvision import transforms
import torch
from transformer import Vit

# Set OPENAI_API_KEY in your environment; never write the key in the code.
oa.api_key = os.environ.get("OPENAI_API_KEY")

UPLOAD_FOLDER = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'uploadedImages')
UPLOAD_FOLDER_2 = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'server_pics')

device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
class_names = ['daisy','roses', 'people','cat', 'dog', 'dandelions']

# Ensure the upload folder exists
os.makedirs(UPLOAD_FOLDER_2, exist_ok=True)


app = Flask(__name__)

app.config['UPLOAD_FOLDER_2'] = UPLOAD_FOLDER_2

images_db = {}
videos_db = {}

ALLOWED_EXTENSIONS = {'png', 'jpg', 'jpeg', 'gif', 'mp4', 'mov'}

def allowed_file(filename):
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in ALLOWED_EXTENSIONS

def save_file(file, folder, filename):
    unique_filename = str(uuid.uuid4()) + secure_filename(file.filename)
    filepath = os.path.join(folder, filename)
    with open(filepath, 'wb') as f:
        f.write(file.read())
    return filepath, unique_filename




#@app.route('/upload', methods = ['POST'])
@app.route('/upload', methods = ['POST'])
def upload():
    if(request.method == 'POST'):       
        file = None
        print(request.files)
        if 'image' in request.files:
            file = request.files['image']
        elif 'video' in request.files:
            file = request.files['video']
        else:
            return jsonify({"message": "No file part in the request"}), 400
        
        if file.filename == '':
            return jsonify({"message": "No selected file"}), 400
        if file and allowed_file(file.filename):
            filename = secure_filename(file.filename)

            full_path, unique_filename = save_file(file, app.config['UPLOAD_FOLDER_2'], filename)
            
            # After saving, process the image as needed
            if filename.rsplit('.', 1)[1].lower() in {'png', 'jpg', 'jpeg', 'gif'}:
                description = image_description(full_path, "what's this image in less than 40 words and solve any question if available in the picture?. Do not write no questions present if no question")
                images_db[unique_filename] = {"filepath": full_path, "description": description}
                return jsonify({"Description": description, "ImageDB": images_db, "file_id": unique_filename})
            else:
                description = video_description(full_path, "Generate a compelling simple grammar description of the video in less than 200 words?")
                videos_db[unique_filename] = {"filepath": full_path, "description":description}
                return jsonify({"Description": description, "ImageDB": videos_db, "file_id": unique_filename})
            
            
        else:
            return jsonify({"message": "File not allowed"}), 400

    

@app.route('/image_info/<image_id>', methods=['GET'])
def get_image_info(image_id):
    if image_id in images_db:
        query = request.args.get('query')
        if query:
            # Fetch the filepath for the given image ID from the database
            image_path = images_db[image_id]['filepath']
            
            # Call the image_description function with the image path and user's query
            description = image_description(image_path, query)
            
            # Return the description obtained from OpenAI
            return jsonify({"description": description})
        else:
            # If no query is provided, return the default description stored in the database
            return jsonify(images_db[image_id])
    elif image_id in videos_db:
        query = request.args.get('query')
        if query:
            #Fetch the filepath for the given image ID from the database
            video_path = videos_db[image_id]['filepath']
            
            # Call the video description with the video path and the user's query
            description = video_description(video=video_path,query=query) 
            
            
            
            # Return the description obtained from the OpenAI
            return jsonify({"Description": description})
        else:
            print("I am here")
            # If no query is provided, return the default description stored in the database
            return jsonify(videos_db[image_id])
            
    else:
        return jsonify({"message": "Image ID not found"}), 404

def find_product():
    pass 
    
def process_query_param(query_param):
   # the ai will receive the query and openai will act here 
    return "Query parameter processed successfully."

# Integrate a translator into it for accessibility
# Integrate a voice command function to the UI 

def image_description(image_path, query):
    with open(image_path, "rb") as image_file:
        encoded_string = base64.b64encode(image_file.read()).decode()
        
        
    # Convert the image to data URL
        data_url = "data:image/jpg;base64," + encoded_string

    response = oa.chat.completions.create(
        model="gpt-4-vision-preview",
        messages=[
            {
                "role": "user",
                "content": [
                    {"type": "text", "text": query},
                    {
                        "type": "image_url",
                        "image_url": {
                            "url": data_url,
                    },
                },
            ],
        }
    ],
    max_tokens=300,
)
    if response.choices:
        message = (response.choices[0].message.content)
        return message
    else:
        return "unable to process image"
    
   

#Describe your video function
def video_description(video, query):
    
    video = cv2.VideoCapture(video)

    base64Frames = []
    while video.isOpened():
        success, frame = video.read()
        if not success:
            break
        _, buffer = cv2.imencode(".jpg", frame)
        base64Frames.append(base64.b64encode(buffer).decode("utf-8"))

    video.release()
    
    PROMPT_MESSAGES = [
    {
        "role": "user",
        "content": [
            "These are frames from a video that I got. Combine them to form a few sentences that you understand. Do not describe the video understanding. Only provide a response to this question asked based on your understanding: " + query,
            *map(lambda x: {"image": x, "resize": 768}, base64Frames[0::50]),
        ],
    },
    ]
    params = {
    "model": "gpt-4-vision-preview",
    "messages": PROMPT_MESSAGES,
    "max_tokens": 200,
    }

    result = oa.chat.completions.create(**params)
    if result.choices:
        message = result.choices[0].message.content
        return message
    else:
        return "Unable to process video"







def load_and_transform_image(image_path, transform):
    
    # Load the image
    image = Image.open(image_path)
    
    # Apply the transformation
    image_tensor = transform(image)
    
    # Add batch dimension
    image_tensor = image_tensor.unsqueeze(0)
    return image_tensor

def predict_image_class(model, image_tensor, class_names, device):
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    class_names = ['daisy','roses', 'people','cat', 'dog', 'dandelions']
    # Ensure model is in eval mode
    model.eval()
    model.to(device)
    
    # Move the image tensor to the same device as the model
    image_tensor = image_tensor.to(device)
    
    # Forward pass to get outputs
    with torch.no_grad():
        outputs = model(image_tensor)
    
    # Convert output probabilities to predicted class
    _, preds = torch.max(outputs, 1)
    idx = preds.item()
    return class_names[idx]

def prediction():
    # Path to your new image
    image_path = "/path/to/your/image.jpg"

    IMG_SIZE = 224
    annual_transform = transforms.Compose(
        [
            transforms.Resize((IMG_SIZE, IMG_SIZE)),
            transforms.ToTensor(),
        ]
    )
    # Assuming annual_transform is the same transformation used during training
    transformed_image = load_and_transform_image(image_path, annual_transform)

    # Predict the class
    predicted_class = predict_image_class(Vit, transformed_image, class_names, device)

    return predicted_class


   
if __name__ == "__main__":
    app.run(debug=False, port=8888)