PImage img;

void setup() {
  size(800, 600);
  img = loadImage("your_image.jpg"); // Replace with the image's file path
  img.loadPixels();
//470 - width
//459 - height
//total pixels = width * height; 470*459 ; 215730

  for (int i = 0; i < 100000; i++) {
    color c = img.pixels[i]; 
    //c = (red,green,blue)
    //c = (red(c),green(c),blue(c));
    float r = red(c);
    float g = green(c);
    float b = blue(c);

    // Swap Red and Blue channels
    img.pixels[i] = color(b, g, r);
  }

  img.updatePixels();
  image(img, 0, 0, width, height);
}
