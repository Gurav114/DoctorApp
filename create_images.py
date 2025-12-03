from PIL import Image, ImageDraw
import os

# Create assets directory if it doesn't exist
os.makedirs('assets/images', exist_ok=True)

def create_simple_image(filename, color, icon_name):
    """Create a simple colored image with text"""
    width, height = 200, 200
    img = Image.new('RGB', (width, height), 'white')
    draw = ImageDraw.Draw(img)
    
    # Draw background circle
    draw.ellipse([10, 10, 190, 190], fill=color, outline=color)
    
    # Draw text
    text = icon_name.upper()[:3]
    draw.text((85, 90), text, fill='white')
    
    img.save(f'assets/images/{filename}')
    print(f'Created {filename}')

# Create images for home screen
colors = {
    'consultation': '#4A7C59',
    'vaccination': '#E8745B',
    'checkup': '#6B9BD1',
    'reports': '#F4A460',
    'prescription': '#8E7CC3',
    'wellness': '#4ECDC4',
}

for name, color in colors.items():
    create_simple_image(f'{name}.png', color, name)

# Create doctor avatar
create_simple_image('doctor_avatar.png', '#E8745B', 'DOC')

# Create appointment backgrounds
create_simple_image('appointment_bg_1.png', '#E8745B', 'APT')
create_simple_image('appointment_bg_2.png', '#6B9BD1', 'APT')
create_simple_image('appointment_bg_3.png', '#4ECDC4', 'APT')

print('All images created successfully!')
