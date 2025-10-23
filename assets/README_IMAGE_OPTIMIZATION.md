# Image Optimization Instructions

To optimize images for better performance, convert your images to WebP format:

1. Install ImageMagick (Windows):
   - Download from: https://imagemagick.org/script/download.php#windows
   - Or use online tools like: https://convertio.co/png-webp/

2. Convert images:
   convert assets/icons/splash_logo.png -quality 80 -define webp:lossless=false assets/icons/splash_logo.webp
   convert assets/icons/app_icon.png -quality 80 -define webp:lossless=false assets/icons/app_icon.webp

3. Benefits of WebP:
   - 25-35% smaller file sizes
   - Faster loading times
   - Better compression than PNG/JPG
   - Supports transparency (like PNG)

4. Update pubspec.yaml to reference .webp files:
   image_path: "assets/icons/app_icon.webp"
   image: assets/icons/splash_logo.webp

Note: WebP format provides better compression and faster loading while maintaining quality.
