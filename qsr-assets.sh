set -eu
mkdir -p public/qsr-assets
for entry in 'cnn-xs:90eaa49bf7b4f41376f9830775d7ba5846e03d9ae21f7d2c5ac180a84de12ff0' 'cnn-s:3292fbd7ab62c862bd44e59b3aa3e69bed51f6d90441f5d8c904c400c7842b00' 'cnn-m:f5d1c334dd486640c562fc6390cb89a6258f1c057d58fd8d56c36d18ac1c3cf1'; do
 model=${entry%%:*}; hash=${entry#*:}; file="public/qsr-assets/$model.bin"
 (curl -fLsS --max-time 30 "https://cdn.jsdelivr.net/gh/sb2702/websr@v0.1.0/weights/websr/$model.bin" -o "$file" || curl -fLsS --max-time 30 "https://huggingface.co/katana-video/websr/resolve/main/weights/websr/$model.bin" -o "$file")
 echo "$hash  $file" | sha256sum -c -
done
for entry in '@websr/websr:websr.js' '@websr/webgl:websr-webgl.js'; do
 pkg=${entry%%:*}; file=${entry#*:}
 if ! curl -fLsS --max-time 30 "https://cdn.jsdelivr.net/npm/$pkg@0.1.0/dist/$file" -o "public/qsr-assets/$file"; then
  echo "Optional local engine download failed: $pkg; browser CDN fallback remains available."
  rm -f "public/qsr-assets/$file"
 fi
done
