/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFERROR    บAutor  ณRicardo Camargo     บ Data ณ  03/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna uma string com o erro na cria็ใo de arquivos       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Interno dos consultores da Microsiga                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function Ferror

Local _cRet, _aMatErr, _nPos, _nError

//Recupera o n๚mero do erro gerado
_nError := Ferror()

//Cria a matriz com as defini็๕es de erros
_aMatErr := { {  2, "Arquivo nao encontrado" },                 ;
              {  3, "Path nao encontrado" },                    ;
              {  4, "Muitos arquivos abertos" },                ;
              {  5, "Acesso negado" },                          ;
              {  6, "Handle invแlido" },                        ;
              {  8, "Mem๓ria insuficiente" },                   ;
              { 15, "Especificado um drive invแlido" },         ;
              { 19, "Tentativa de gravar em disco protegido" }, ;
              { 21, "Disco nao pronto" },                       ;
              { 23, "Erro de CRC" },                            ;
              { 29, "Erro de grava็ao" },                       ;
              { 30, "Erro de leitura" },                        ;
              { 32, "Viola็ao de compartilhamento" },           ;
              { 33, "Viola็ao de travamento" } }

//Busca no array a defini็ใo do erro
_nPos := ascan( _aMatErr, { |_ele| _nError == _ele[1] } )

//Verifica se existe o numero do erro e retorna uma string
if _nPos == 0
    _cRet := "99-Sem defini็ใo"
  else
    _cRet := alltrim(str(_nError)) + " - " + _aMatErr[_nPos][2]
endif

If _nError != 0
	MsgAlert(_cRet)
	Return .F.
EndIf

Return .T.
