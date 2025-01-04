chmod +x setup-bitcoin.sh
./setup-bitcoin.sh
pip3 install -r ./requirements.txt
jupyter nbconvert --execute ./chapter-12/Chapter12.ipynb --to python
python3 chapter-12/Chapter12.py