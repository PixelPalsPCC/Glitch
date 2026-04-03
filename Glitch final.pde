PImage img;

void setup() {
  size(400, 400);
  img = loadImage("animals.jpg"); // Replace with the image's file path
  img.loadPixels();
//470 - width
//459 - height
//total pixels = width * height; 470*459 ; 215730

  for (int i = 0; i < img.pixels.length; i++) {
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
  image(img, 0, 0, 400,400);
}
