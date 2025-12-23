#!/bin/bash
set -e

# 创建 testbed 目录
mkdir -p /testbed

echo ">>> Cloning repository: KhronosGroup/glTF-Blender-IO..."
# Clone 代码到 /testbed/repo_name
git clone https://github.com/KhronosGroup/glTF-Blender-IO.git /testbed/glTF-Blender-IO

echo ">>> Checking out commit: 2423afdec5f3aeed7637638c878b4736f8773b77..."
cd /testbed/glTF-Blender-IO
git checkout 2423afdec5f3aeed7637638c878b4736f8773b77

echo ">>> Repository setup complete."

pip install -e .[dev]
pip install -e .[test]

pip install "urllib3<2" "bcrypt<4.0" aiofiles python multipart ujson "jinja2<3.1"