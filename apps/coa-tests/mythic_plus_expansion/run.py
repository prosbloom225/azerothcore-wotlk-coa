import os
from pathlib import Path
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
INCLUDE = HERE.parents[2] / 'modules/mod-coa-mythic-plus/src'


def main():
    compiler = shutil.which(os.environ.get('CXX', 'cl.exe' if os.name == 'nt' else 'c++'))
    assert compiler
    with tempfile.TemporaryDirectory(prefix='coa-mythic-plus-expansion-') as directory:
        out = Path(directory)
        cpp = HERE / 'harness.cpp'
        exe = out / ('harness.exe' if os.name == 'nt' else 'harness')
        flags = (['/nologo', '/std:c++20', '/EHsc', '/I' + str(INCLUDE), str(cpp), '/Fe' + str(exe)]
                 if Path(compiler).stem.lower() == 'cl'
                 else ['-std=c++20', '-I', str(INCLUDE), str(cpp), '-o', str(exe)])
        subprocess.run([compiler, *flags], cwd=out, check=True, timeout=120)
        subprocess.run([str(exe)], cwd=out, check=True, timeout=30)


if __name__ == '__main__':
    main()
