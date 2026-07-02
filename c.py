import argparse
import os
from huggingface_hub import snapshot_download
from huggingface_hub.utils import LocalEntryNotFoundError, RepositoryNotFoundError

def download_hf_item_snapshot(item_name: str, download_path: str, repo_type: str, item_type: str):
    """
    下载 Hugging Face 数据集或模型
    
    Args:
        item_name: 数据集或模型仓库名称
        download_path: 本地存储路径
        repo_type: 仓库类型（dataset/model/space）
        item_type: 下载类型描述（用于日志输出）
    """
    try:
        os.makedirs(download_path, exist_ok=True)
        
        print(f"开始下载 {item_type}: {item_name}")
        print(f"目标路径: {os.path.abspath(download_path)}")
        
        snapshot_download(
            repo_id=item_name,
            repo_type=repo_type,
            local_dir=download_path,
        )
        
        print(f"{item_type} {item_name} 下载完成！文件已保存至 {download_path}")
        
    except RepositoryNotFoundError:
        print(f"错误：未找到{item_type}仓库 {item_name}，请检查名称是否正确")
    except LocalEntryNotFoundError:
        print(f"错误：本地缓存中未找到 {item_name}，请检查网络或仓库名称")
    except Exception as e:
        # 处理HTTP或权限等其他错误
        if "401" in str(e) or "Unauthorized" in str(e):
            print(f"错误：无权限访问 {item_name}，请先执行 `huggingface-cli login` 登录")
        elif "Permission denied" in str(e):
            print(f"错误：无权限写入路径 {download_path}，请检查目录权限")
        else:
            print(f"下载失败：{str(e)}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="用 snapshot_download 下载 Hugging Face 数据集或模型")
    parser.add_argument("item_name", help="数据集或模型仓库名称（如 'imbert-base-uncased'、'HuggingFaceFW/fineweb-2'）")
    parser.add_argument("download_path", help="本地存储路径")
    parser.add_argument("--type", "-t", type=str, choices=["dataset", "model"], default="model", 
                        help="下载类型：dataset 或 model（默认：model）")
    args = parser.parse_args()
    
    # 根据类型设置 repo_type
    repo_type = args.type
    
    # 设置描述用于日志
    item_type = "数据集" if args.type == "dataset" else "模型"
    
    download_hf_item_snapshot(args.item_name, args.download_path, repo_type, item_type)
