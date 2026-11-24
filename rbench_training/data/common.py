from pathlib import Path
import json,os,tempfile
P=Path(os.environ.get("RBENCH_PROJECT", '/project_c20250301/260401022'))
R=Path(os.environ.get("RBENCH_PREP_RUN", P/'runs/gr00t-n17-mixed-20261120'))
D=Path(os.environ.get("RBENCH_DATASET", P/'datasets/lerobot/rbench-gr00t-n17-v21-mixed'))
S=Path(os.environ.get("RBENCH_SOURCE", P/'datasets/lerobot/rbench-pi05-v21'))
def save(path,value,lines=False):
 path.parent.mkdir(parents=True,exist_ok=True)
 with tempfile.NamedTemporaryFile(mode='w',dir=path.parent,delete=False) as f:
  if lines:
   for x in value:f.write(json.dumps(x,ensure_ascii=False)+'\n')
  else:json.dump(value,f,ensure_ascii=False,indent=2)
 os.replace(f.name,path)
def rows(path): return [json.loads(s) for s in path.read_text().splitlines()]
def rel(i):return f'data/chunk-{i//1000:03d}/episode_{i:06d}.parquet'
def vid(i,c):return f'videos/chunk-{i//1000:03d}/observation.images.{c}/episode_{i:06d}.mp4'
def loadjobs():return rows(R/'manifest.jsonl')
