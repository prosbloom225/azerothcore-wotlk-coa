import os
from pathlib import Path
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent


def main():
    compiler = shutil.which(os.environ.get('CXX', 'c++'))
    assert compiler, 'Enable a C++20 compiler.'
    with tempfile.TemporaryDirectory(prefix='coa-ptr-scaled-items-') as directory:
        exe = Path(directory) / 'test'
        subprocess.run([compiler, '-std=c++20', '-Wall', '-Wextra', '-Werror', str(HERE / 'test.cpp'), '-o', str(exe)],
                       check=True, timeout=60)
        subprocess.run([str(exe)], check=True, timeout=15)
    print('PASS: PTR copy scaled item records and dump entry remapping')


if __name__ == '__main__':
    main()
