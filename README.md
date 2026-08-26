    

git clone https://github.com/danielvieira95/Aplicacoes_Mobile_26.git .

cd "C:\SENAI\SENAI-quarto-semestre\Aplicacoes_Mobile_26"     

code . 

--------------------------------------------------------------------------------------

git remote -v   

PS C:\SENAI\SENAI-quarto-semestre\Aplicacoes_Mobile_26> git remote -v
origin  https://github.com/danielvieira95/Aplicacoes_Mobile_26.git (fetch)
origin  https://github.com/danielvieira95/Aplicacoes_Mobile_26.git (push)

--------------------------------------------------------------------------------------


git remote set-url origin https://github.com/LANDOSOUZA/aplicacoes-mobile-26.git

git remote -v   

origin  https://github.com/LANDOSOUZA/aplicacoes-mobile-26.git (fetch)
origin  https://github.com/LANDOSOUZA/aplicacoes-mobile-26.git (push)

--------------------------------------------------------------------------------------

git branch
* master

git branch -M main
* main
--------------------------------------------------------------------------------------

git status

git add .

git commit -m "README com instruções sobre o Git Hub"

git push

git diff README.md - ver o que foi alterado depois do último commit

-------------------------------------------------------------------------------------

git push -u origin main - Erro
Isso costuma acontecer quando o computador (provavelmente da escola/SENAI) já tinha um login de outra pessoa salvo no Gerenciador de Credenciais do Windows.

Como resolver — trocar a credencial salva:

Abra o Gerenciador de Credenciais do Windows (digite "Gerenciador de Credenciais" no menu Iniciar).
Vá em Credenciais do Windows.
Procure uma entrada relacionada a git:https://github.com.
Remova essa entrada (Remover).
Rode o push de novo:

Se preferir, também dá pra fazer isso direto pelo terminal, sem entrar no Windows:
git credential-manager github logout

--------------------------------------------------------------------------------------

1. Adicionar o repositório do professor como remoto extra

git remote add upstream https://github.com/danielvieira95/Aplicacoes_Mobile_26.git

2. Confirmar que agora tem os dois remotos

git remote -v

Deve aparecer origin (o seu) e upstream (o do professor).

3. Buscar as atualizações do professor

git fetch upstream

4. Mesclar as atualizações na sua branch main

git merge upstream/main --allow-unrelated-histories

(troque main por master se a branch dele tiver esse nome — pode conferir com git branch -a depois do fetch)

5. Se não der conflito, enviar pro seu repositório

git push origin main

Esse fluxo você só precisa configurar uma vez (o remote add upstream); nas próximas vezes, basta repetir os passos 3, 4 e 5 sempre que o professor atualizar o dele.