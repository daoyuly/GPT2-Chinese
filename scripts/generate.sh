python generate.py \
  --device 0 \
  --length 900 \
  --tokenizer_path cache/vocab_small.txt \
  --model_path model/final_model \
  --prefix "[CLS]最美的不是下雨天，是曾与你躲过雨的屋檐" \
  --topp 1 \
  --temperature 1.0
