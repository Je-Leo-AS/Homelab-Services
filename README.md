# 1. Salva o arquivo
curl -o start-all.sh https://raw.githubusercontent.com/username/repo/main/start-all.sh
# ou copia e cola com nano/vim

# 2. Dá permissão de execução (só uma vez)
chmod +x start-all.sh

# 3. Usa pra sempre:
./start-all.sh               # sobe tudo
./start-all.sh down          # desce tudo
./start-all.sh restart       # reinicia tudo
./start-all.sh pull          # atualiza imagens
./start-all.sh logs          # segue os logs de todos os serviços