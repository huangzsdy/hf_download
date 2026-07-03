import argparse
import shutil
from pathlib import Path
from transformers import AutoModelForCausalLM, AutoTokenizer, AutoConfig

def convert(input_dir: str, output_dir: str):
    input_dir = Path(input_dir)
    output_dir = Path(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    # 1. 模型 + config
    model = AutoModelForCausalLM.from_pretrained(
        input_dir,
        trust_remote_code=True,
        torch_dtype="auto",
    )
    model.save_pretrained(output_dir, safe_serialization=False)

    # 2. tokenizer（关键）
    try:
        tokenizer = AutoTokenizer.from_pretrained(
            input_dir,
            trust_remote_code=True,
        )
        tokenizer.save_pretrained(output_dir)
    except Exception as e:
        print("⚠️ tokenizer 不存在或加载失败:", e)

    # 3. generation_config
    gen_cfg = input_dir / "generation_config.json"
    if gen_cfg.exists():
        shutil.copy(gen_cfg, output_dir / "generation_config.json")

    print("✅ 转换完成，可直接用于 HF AutoModel / pipeline")

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--input", required=True)
    parser.add_argument("--output", required=True)
    args = parser.parse_args()
    convert(args.input, args.output)