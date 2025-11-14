#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmGetFileDB(cFileName, cDateIni, cDateEnd)
Local aFiles := MPSysMemoList(cFileName, cDateIni, cDateEnd, .T.)
Local aFolders := {}
Local nLen := Len(aFiles)
Local aPath
Local nI

//TODO: criar interface para manipulação de arquivos.
//aFiles conterá os arquivos salvos no banco. Pastas sem arquivos não são retornadas.
//Pastas que sempre devem existir deverão sempre estar presentes, no entanto,
//isso ainda precisa ser acertado na MPSysMemoList e será feito quando esta função for retomada.
//Com o quarto parâmetro como .t., esta função retorna as pastas de forma aninhada, no seguinte formato:
//{ NOME_DA_PASTA, DATAHORA_ULTIMA_GRAVAÇÃO, { ... LISTA DE SUB - PASTAS ... }, { ... LISTA DE ARQUIVOS ... } }
//Cada item da lista de subpastas é igual ao formato acima, o formato dos arquivos é o seguinte: 
//{ NOME_ARQUIVO, DATAHORA_ULTIMA_GRAVACAO }

Return