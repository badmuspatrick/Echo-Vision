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
import mimetypes
from PIL import Image

# Set OPENAI_API_KEY in your environment; never write the key in the code.
oa.api_key = os.environ.get("OPENAI_API_KEY")
if not oa.api_key:
    print("OPENAI_API_KEY is not set, so descriptions will fail until you set it.")

# Any current OpenAI model that accepts images. gpt-4-vision-preview has been retired.
MODEL = os.environ.get("OPENAI_MODEL", "gpt-6-luna")
# Frames sent per video: one every 50 frames, up to this many, to keep the cost down.
MAX_VIDEO_FRAMES = 10

UPLOAD_FOLDER = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'uploadedImages')
UPLOAD_FOLDER_2 = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'server_pics')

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
    # Save under the unique name so two uploads with the same name don't overwrite each other.
    filepath = os.path.join(folder, unique_filename)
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
            try:
                if filename.rsplit('.', 1)[1].lower() in {'png', 'jpg', 'jpeg', 'gif'}:
                    description = image_description(full_path, "what's this image in less than 40 words and solve any question if available in the picture?. Do not write no questions present if no question")
                    images_db[unique_filename] = {"filepath": full_path, "description": description}
                    return jsonify({"Description": description, "file_id": unique_filename})
                else:
                    description = video_description(full_path, "Generate a compelling simple grammar description of the video in less than 200 words?")
                    videos_db[unique_filename] = {"filepath": full_path, "description":description}
                    return jsonify({"Description": description, "file_id": unique_filename})
            except Exception as error:
                print("Description failed:", error)
                return jsonify({"message": "Could not describe this file. Check the server's OpenAI key and model."}), 502
            
            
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
            try:
                description = image_description(image_path, query)
            except Exception as error:
                print("Description failed:", error)
                return jsonify({"message": "Could not answer this question right now."}), 502
            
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
            try:
                description = video_description(video=video_path, query=query)
            except Exception as error:
                print("Description failed:", error)
                return jsonify({"message": "Could not answer this question right now."}), 502
            
            
            
            # Return the description obtained from the OpenAI
            # Lowercase key, the same as for images, because the app reads 'description'.
            return jsonify({"description": description})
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

    # Convert the image to data URL with its real type (jpeg, png or gif)
    mime_type = mimetypes.guess_type(image_path)[0] or "image/jpeg"
    data_url = f"data:{mime_type};base64," + encoded_string

    response = oa.responses.create(
        model=MODEL,
        input=[{
            "role": "user",
            "content": [
                {"type": "input_text", "text": query},
                {"type": "input_image", "image_url": data_url},
            ],
        }],
        max_output_tokens=300,
    )
    return response.output_text or "unable to process image"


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
    
    frames = base64Frames[0::50][:MAX_VIDEO_FRAMES]
    if not frames:
        return "Unable to process video"

    content = [{
        "type": "input_text",
        "text": "These are frames from a video that I got. Combine them to form a few sentences that you understand. Do not describe the video understanding. Only provide a response to this question asked based on your understanding: " + query,
    }]
    content += [{"type": "input_image", "image_url": "data:image/jpeg;base64," + frame} for frame in frames]

    result = oa.responses.create(model=MODEL, input=[{"role": "user", "content": content}], max_output_tokens=200)
    return result.output_text or "Unable to process video"


def load_and_transform_image(image_path, transform):
    
    # Load the image
    image = Image.open(image_path)
    
    # Apply the transformation
    image_tensor = transform(image)
    
    # Add batch dimension
    image_tensor = image_tensor.unsqueeze(0)
    return image_tensor

def predict_image_class(model, image_tensor, class_names, device):
    import torch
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
    # Imported here so the server starts without PyTorch or the training data.
    # Importing transformer.py trains the model straight away.
    from torchvision import transforms
    from transformer import Vit
    device = None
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