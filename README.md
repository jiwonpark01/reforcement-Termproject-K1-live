# K1 자동 주행 시연 · Live04

공식 텀프로젝트 환경에서 실행하는 시연 패키지입니다. Python 3.11(데스크톱 검증 버전 3.11.18), Ubuntu, NVIDIA GPU 환경을 사용합니다. 공식 맵과 시뮬레이터는 별도로 설치합니다. 이미 노트북에서 공식 맵이 실행된다면 기존 환경을 유지하세요.

## 공식 환경이 설치된 노트북

처음 내려받을 때 다음 명령을 실행합니다.

```bash
cd "$HOME"
git clone https://github.com/jiwonpark01/reforcement-Termproject-K1-live.git
cd reforcement-Termproject-K1-live
sha256sum -c SHA256SUMS
bash run.sh
```

이미 시연 저장소를 복제했다면 해당 폴더에서 업데이트합니다.

```bash
git pull --ff-only origin main
sha256sum -c SHA256SUMS
bash run.sh
```

공식 환경의 기본 경로는 ~/kw_rl_termprj_2026 입니다. 다른 위치라면 아래처럼 지정합니다.

```bash
K1_COURSE_ROOT=/absolute/path/to/kw_rl_termprj_2026 bash run.sh
```

## 공식 환경이 없는 경우

git, curl, NVIDIA 드라이버와 그래픽 데스크톱이 필요합니다. 새 환경에서만 다음 설치 절차를 진행하고 위 시연 명령을 실행합니다.

```bash
cd "$HOME"
nvidia-smi
command -v uv || curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
git clone https://github.com/lab-dream/kw_rl_termprj_2026.git
cd kw_rl_termprj_2026
git checkout 6ebcef6b1016a73b18d10a312cba8c515a702a4d
git submodule update --init --recursive
./setup.sh
source activate.sh
python -m pytest -q tests
```

## 시연 및 점검

뷰어를 열면 자동으로 출발합니다. 첫 실행은 CUDA 커널 컴파일에 시간이 걸릴 수 있어 시연 전에 한 번 실행하세요. 개인 노트북의 Warp 빌드와 GPU 드라이버 변경 사항은 포함하지 않습니다. 기존 노트북 환경을 다시 설치할 필요가 없습니다.

시연 저장소에서 화면 없이 1회 주행하려면 다음을 실행합니다.

```bash
bash run.sh --no-viewer --runs 1
```

기본 출발 노이즈는 0입니다. 뷰어는 기본 리스폰 모드이며 화면 없는 평가에서는 낙상 시 종료합니다. 기록은 logs/live04.csv에 저장됩니다. Live04는 계단 상승 명령만 변경했습니다. 기존 50회 평가(44회 완주)는 상승 0.3 m/s인 Live03의 결과입니다. 노트북에서 전체 주행을 별도로 확인하세요.

## 최종 설정

- base.pt는 EXP02D 모델 5346, hurdle.pt는 EXP22D 모델 5844입니다. 기존 k1_stairs_12cm_demo.pt는 이전 버전이며 실행에 사용하지 않습니다.
- 험지 0.6, 계단 상승 0.4, 하강 0.3, 선택된 직선 평지 0.84, 낮은 허들 0.5 m/s를 목표로 합니다. 실제 속도는 코너와 감속 구간에서 달라집니다.
- 드라이버는 코스 위치와 공 좌표를 사용합니다. 허들 진입 시 두 정책의 행동 출력을 1.5초 동안 선형 보간합니다. 계단에서 별도 회전 증폭은 사용하지 않습니다.
