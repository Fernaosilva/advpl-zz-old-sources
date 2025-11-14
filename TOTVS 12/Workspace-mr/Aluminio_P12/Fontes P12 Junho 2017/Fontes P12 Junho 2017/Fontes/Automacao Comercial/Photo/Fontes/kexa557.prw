#include "tbiconn.ch"
#include "protheus.ch"
#include "fileio.ch"
#include "kexa557.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA557   บAutor  ณMarcelo L. Hruschka บ Data ณ  06/30/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRe-envio de movimentacao gerada pela exportacao. Valida dataบฑฑ
ฑฑบ          ณque esta no arquivo... somente pelo dia, e tenta compactar  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS		                                         		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXA557()

Local cCombo     := ""
Local aCombo     := {}
Local _nI

Private cMarca   := GetMark()
Private lInverte := .F.
Private _aArqMov := {}
Private oEnvio
Private _cArqTrb
Private _cIndTrb
Private _oEnvio, _oCbx
Private _aEmail := {}
Private _cEmail := ""
Private oMark
Private _cMail1 := Space(90)
Private _cMail2 := Space(90)
Private _cMail3 := Space(90)
Private _cMail4 := Space(90)
Private _dData  := CTOD("")

// Variaveis de e-mail
Private cEmail    := GetNewPar("MV_MAILDES","")
Private cAccount  := GetNewPar("MV_RELACNT","")
Private cPass     := GetNewPar("MV_RELPSW","")
Private cServer   := GetNewPar("MV_SERVER","")
Private cFrom     := GetNewPar("MV_MAILORI","")
Private cAssunto  := STR0002
Private cMensagem := ""
Private cEmailCc  := GetNewPar("MV_KMCC","") 
Private cEmailBcc := GetNewPar("MV_KMBCC","")

// Valida Servidor
//If Empty(cEmail) .Or. Empty(cAccount) .Or. Empty(cPass) .Or. Empty(cServer) .Or. Empty(cFrom)
If Empty(cServer) .Or. Empty(cFrom)
	AVISO(OemToAnsi(STR0003),OemToAnsi(STR0004),{"OK"}) 
	//"Sem Configuracao" # "Parametros para envio de e-mail nao estao configurados"
	Return
Endif

// Monta Array de e-mail
cMonta := AllTrim(cEmail+","+cEmailCc)
cTmp   := ""
For _nI := 1 To Len(cMonta)
	If Substr(cMonta,_nI,1) $ ";, "
		If !Empty(cTmp)
    		AADD(_aEmail,cTmp)
      Endif
		cTmp := ""
	Else
		cTmp += Substr(cMonta,_nI,1)
	Endif
Next
If !Empty(cTmp)
   AADD(_aEmail,cTmp)
Endif
If Len(_aEmail) > 0
	_cEmail := _aEmail[1]
Endif

// Definicao das fontes
DEFINE FONT _o1Fnt NAME "Verdana" SIZE 0,-20 BOLD

// Arquivo de Trabalho Faturas
_cArqTrb := CriaTrab({	{"T_ARQUIVO"	, "C" , 12 , 0 } ,;
{"T_OK"     	, "C" , 02 , 0 } ,;
{"T_DATA"     	, "C" , 16 , 0 }},;
.T. )   
_cIndTrb := CriaTrab(nil,.F.)
dbUseArea(.T.,,_cArqTrb,"TRB",.T.)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPor solicita็ใo da Kodak, ordenar a exibi็ใo dos    ณ
//ณdados a exportar pela ultima data e agrupar todos osณ
//ณarquivos LJ para facilitar a busca                  ณ
//ณ                                                    ณ
//ณ22/03/2005 - Fabio Fongaro                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Index On SUBSTR(T_DATA,1,8)+T_ARQUIVO+SUBSTR(T_DATA,9,LEN(T_DATA)) To &_cIndTrb Descending 

// Acerta _aCampos para o Browse (Mark)
_aCampos := {}
AADD(_aCampos,{"T_OK"      , ,""         		    ,"@X@" })
AADD(_aCampos,{"T_ARQUIVO" , ,OemToAnsi(STR0005),      })	//"Arq Movimento"
AADD(_aCampos,{"T_DATA"    , ,OemToAnsi(STR0006),      })	//"Data/Hora Criacao"

// Verifica arquivos
LjMsgRun(OemToAnsi(STR0007),OemToAnsi(STR0008),{||BuscaArq()}) //"Buscando arquivos de movimentacao ja enviados..." # "Aguarde..."

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Criacao da Interface                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG _oEnvio TITLE OemToAnsi(STR0011) FROM 104,199 TO 631,829 PIXEL	//"Re-Envio de movimentacao"

// Primeiro quadro: lista dos arquivos
@ 010,005 To 187,150 LABEL OemToAnsi(STR0012) COLOR CLR_BLUE OF _oEnvio PIXEL		//"Arquivos gerados:"
@ 020,010 Say OemToAnsi(STR0013) Size 145,8 OF _oEnvio PIXEL	//"Escolha os arquivos, na lista, abaixo e confirme o envio."
@ 030,010 Say OemToAnsi(STR0014) Size 135,8 OF _oEnvio PIXEL	//"Obs.: Os arquivos abaixo jแ foram enviados sera feito um re-envio."
oMark:=MsSelect():New("TRB","T_OK",,_aCampos,lInverte,cMarca,{043,07,182,148})
oMark:oBrowse:lCanAllMark:=.T.
oMark:oBrowse:lHasMark	 :=.T.

// Segundo quadro: gerar novamente, de acordo com a data
@ 010,160 To 107,305 LABEL OemToAnsi(STR0015) COLOR CLR_BLUE OF _oEnvio PIXEL		//"Gerar novamente:"
@ 020,165 Say OemToAnsi(STR0016) Size 135,8 OF _oEnvio PIXEL	//"Nesta opcao, sera possivel gerar novamente"
@ 030,165 Say OemToAnsi(STR0017) Size 135,8 OF _oEnvio PIXEL	//"o arquivo de exportacao, de acordo com o que "
@ 040,165 Say OemToAnsi(STR0018) Size 135,8 OF _oEnvio PIXEL	//"foi exportado, na data abaixo informada."
@ 050,165 Say OemToAnsi(STR0019) Size 135,8 OF _oEnvio PIXEL	//"Ao confirmar, sera enviado um e-mail para os"
@ 060,165 Say OemToAnsi(STR0020) Size 135,8 OF _oEnvio PIXEL	//"destinatarios abaixo relacionados."

@ 085,166 Say OemToAnsi(STR0021) Size 50,15 FONT _o1Fnt COLOR CLR_RED OF _oEnvio PIXEL		//"Data:"
@ 085,230 Get _dData Size 68,15 FONT _o1Fnt COLOR CLR_RED VALID ValData() OF _oEnvio PIXEL

// Terceiro quadro: emails adicionais
@ 115,160 To 187,305 LABEL OemToAnsi(STR0022) COLOR CLR_BLUE OF _oEnvio PIXEL		//"E-mail(s) adicionais:"
@ 125,165 Get _cMail1 Size 135,10 OF _oEnvio PIXEL
@ 140,165 Get _cMail2 Size 135,10 OF _oEnvio PIXEL
@ 155,165 Get _cMail3 Size 135,10 OF _oEnvio PIXEL
@ 170,165 Get _cMail4 Size 135,10 OF _oEnvio PIXEL

// Lista dos emails a serem enviados
If Len(_aEmail) > 1
   _cMsgRece := OemToAnsi(STR0023)		//"Os e-mail's que receberao o arquivo sao:"
Else
   _cMsgRece := OemToAnsi(STR0024)		//"O e-mail que recebera o arquivo e':"     
Endif
@ 205,005 Say OemToAnsi(_cMsgRece) Size 170,8 OF _oEnvio PIXEL
@ 215,005 Say OemToAnsi(STR0025) Size 170,8 OF _oEnvio PIXEL	//"Poderao ser informados outros, no quadro acima."
@ 210,150 COMBOBOX _oCbx VAR _cEmail ITEMS _aEmail SIZE 165,021 OF _oEnvio PIXEL

// Botoes de controle
DEFINE SBUTTON TYPE 2 ENABLE FROM 250,276 OF _oEnvio ACTION(_oEnvio:End())   					// Cancela
DEFINE SBUTTON TYPE 1 ENABLE FROM 250,236 OF _oEnvio ACTION(Confirma())    					// Confirma
//DEFINE SBUTTON TYPE 3 ENABLE FROM 250,196 OF _oEnvio ACTION(_oEnvio:End())               	// Exclui

// Ativa tela
Activate Dialog _oEnvio Centered

// Apaga arquivo temporario
DbSelectArea("TRB")
TRB->(DbCloseArea())
Ferase(_cArqTrb+".DBF")
Ferase(_cIndTrb+OrdBagExt())

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuscaArq  บAutor  ณMarcelo L. Hruschka บ Data ณ  06/30/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a verificacao de arquivos que ainda nao foram compact-  บฑฑ
ฑฑบ          ณados e efetua a compactacao dos mesmos. Ainda assim busca   บฑฑ
ฑฑบ          ณarquivos que ja foram enviados, e monta array de envio de   บฑฑ
ฑฑบ          ณemail. 																	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS		                                            		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function BuscaArq()

Local _aZipar  := {}
Local _aDir    := {}
Local _aArqExp := {}
Local _nI              
Local _nE

// Recria o arquivo .Zip
// Para os *.TR* que ainda nao tinha sido compactados, somente no diretorio \ENVIAR
_aArqs := Directory("\ENVIAR\*.TR*")
For _nI := 1 to Len(_aArqs)
	// Valida empresa e filial
	If Substr(_aArqs[_nI,1],3,2) <> SM0->M0_CODIGO
		Loop
	Endif
	If Substr(_aArqs[_nI,1],5,2) <> SM0->M0_CODFIL
		Loop
	Endif
	_cDia := Substr(_aArqs[_nI,1],7,2)
	// Adiciona array para compactar arquivos e depois exclui-los
	AADD(_aZipar,{"\ENVIAR\"+_aArqs[_nI,1],_cDia})
Next

// Se foram encontrados arquivos ainda nao compactados, compacta
If Len(_aZipar) > 0
	_cDiaAnt := _aZipar[1,2]
	_aArqExp := {}
	For _nI := 1 to Len(_aZipar)
		If _cDiaAnt <> _aZipar[_nI,2] .And. Len(_aArqExp) > 0 .Or. _nI == Len(_aZipar)
			_cArqZip := "\ENVIAR\ZP" + SM0->M0_CODIGO + SM0->M0_CODFIL + _cDiaAnt + ".MZP"
			// Compacta movimento, e tenta 10 vezes
			_nZip := 1
			_cMsg := "--> "+OemToAnsi(STR0026) + _cArqZip	//"Compactando movimento do dia " + _cDiaAnt + " em "
			While .T.
				KConOut(_cMsg)
				_lRes := MSCOMPRESS(_aArqExp,_cArqZip,"")
				If File(_cArqZip)
					Exit
				Endif
				_nZip++
				If _nZip > 10
					Exit
				Endif
				_cMsg += OemToAnsi(STR0027) + AllTrim(Str(_nZip))		//" tentativa "
			End
			// Se gerou o arquivo .MZP, apaga os arquivos de movimento
			If File(_cArqZip)
				For _nE := 1 to Len(_aArqExp)
					Ferase(_aArqExp[_nE])
				Next
			Endif
			// Zera variavel para o proximo zip
			_aArqExp := {}
			_cDiaAnt := _aZipar[_nI,2]
		Endif
		AADD(_aArqExp,_aZipar[_nI,1])
	Next
Endif

// Verifica arquivos existentes na pasta enviar
// E move para a pasta \ENVIADOS
_aDir := Directory("\ENVIAR\*.*")
For _nI := 1 to Len(_aDir)
	// Valida empresa e filial
	If Substr(_aDir[_nI,1],3,2) <> SM0->M0_CODIGO
		Loop
	Endif
	If Substr(_aDir[_nI,1],5,2) <> SM0->M0_CODFIL
		Loop
	Endif
	// Move para pasta \ENVIADOS
	kMoveArq("\ENVIAR\"+_aDir[_nI,1],"\ENVIADOS\")
Next

// Verifica arquivos existentes na pasta enviados
_aDir := Directory("\ENVIADOS\*.*")
For _nI := 1 to Len(_aDir)
	// Valida empresa e filial
	If Substr(_aDir[_nI,1],3,2) <> SM0->M0_CODIGO
		Loop
	Endif
	If Substr(_aDir[_nI,1],5,2) <> SM0->M0_CODFIL
		Loop
	Endif
	// Adiciona ao array com os arquivos
	AADD(_aArqMov,{_aDir[_nI,1],_aDir[_nI,3],_aDir[_nI,4],""})
Next

// Adiciona registros ao arquivo TRB
For _nI := 1 to Len(_aArqMov)
	DbSelectArea("TRB")
	If RecLock("TRB",.T.)
		Replace T_ARQUIVO with _aArqMov[_nI,1] ,;
		T_DATA    with DTOC(_aArqMov[_nI,2]) + " - " + _aArqMov[_nI,3]
		TRB->(MsUnlock())
	Endif
Next

TRB->(DbCommit())
TRB->(DbGoTop())

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConfirma  บAutor  ณMarcelo L. Hruschka บ Data ณ  06/30/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz o tratamento de qual rotina sera chamada para envio do  บฑฑ
ฑฑบ          ณemail da movimentacao.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS		                                            		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Confirma()

Local _nRecno
Local _nMark

Private _cArqMov := ""

If Empty(_dData)
	LjMsgRun(OemToAnsi(STR0028),OemToAnsi(STR0008),{||ReEnvSel()})	
	//"Enviando e-mail da movimentacao selecionada..." # "Aguarde..."
Else
	// Verifica se foi escolhido algum arquivo
	DbSelectArea("TRB")
	_nRecno := TRB->(Recno())
	_nMark  := 0
	TRB->(DbGoTop())
	While !TRB->(Eof())
		If Marked("T_OK")
			_nMark++
			If RecLock("TRB",.F.)
				Replace T_OK with Space(2)
				TRB->(MsUnlock())
			Endif
		Endif
		TRB->(DbSkip())
	End
	TRB->(DbCommit())
	TRB->(DbGoTo(_nRecno))
	oMark:oBrowse:Refresh()
	If _nMark > 0
		AVISO(OemtoAnsi(STR0044),OemtoAnsi(STR0045) + OemtoAnsi(STR0046) + 	OemToAnsi(STR0047),{"OK"})
		//"Arquivos" # "Quando for informado uma data, nao sera possivel escolher os arquivos. Caso deseje "
		//"selecionar arquivo, apague o valor informado na data! Os arquivos selecinados foram desmarcados"
		//" para que possa ser gerado um novo arquivo de movimento com a data informada."
		Return(.F.)		//Retorna para a tela
	Endif
	
	Processa({||BuscaMov()},OemtoAnsi(STR0029) + DTOC(_dData))		//"Buscando movimento exportado em: "
	
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuscaMov  บAutor  ณMarcelo L. Hruschka บ Data ณ  06/30/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera arquivo MZP com o movimento do dia selecionado.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS		                                           		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function BuscaMov()

Local _aTable  := {}
Local _cTmp    := ""
Local _aArqExp := {}     
Local _xArqZip := ""
Local _cSufixo   := StrZero(Day(_dData),2) + StrZero(Month(_dData),2) + Substr(StrZero(Year(_dData),4),3,2)
Local _cSX2Filtro := SX2->(DbFilter())
Local _nI  , _nC      
Local _nJ          
Local _nE

// Verifica todas as tabelas que seriam possiveis serem exportadas
DbSelectArea("PD8")
PD8->(DbGoTop())
While !PD8->(Eof())

	If PD8->PD8_FILEXP == SM0->M0_CODFIL
		
		//	If PD8->PD8_LEXP == "S"   -> Nao verifica campo LEXP, pois serao verificadas todas as
		// tabelas que poderiam ter sido exportadas
		For _nI := 1 to Len(PD8->PD8_TABELA)
			If Substr(PD8->PD8_TABELA,_nI,1) $ ", "
				If !Empty(_cTmp)
					AADD(_aTable,{_cTmp,PD8->PD8_PREFIX,PD8->PD8_FILEXP})
				Endif
				_cTmp := ""
			Else
				_cTmp += Substr(PD8->PD8_TABELA,_nI,1)
			Endif
		Next
		If !Empty(_cTmp)
			AADD(_aTable,{_cTmp,PD8->PD8_PREFIX,PD8->PD8_FILEXP})
		Endif
	
	EndIf
	
	PD8->(DbSkip())

End

// Inicia a exportacao
ProcRegua(Len(_aTable)+1)

For _nI := 1 to Len(_aTable)

	// Busca a tabela no SX2
	_cAlias    := _aTable[_nI,1]
	DbSelectArea("SX2")
	Set Filter to
	DbSetOrder(1)
	If !DbSeek(_cAlias) 
	   If _cAlias <> "SX6"
		   AVISO(OemToAnsi(STR0030),OemtoAnsi(STR0031),{"OK"})
		   //"ERRO" # "Tabela " + _cAlias + " nao foi encontrada no SX2"
	   Endif
		IncProc()
		Loop
	Endif
	
	IncProc(_cAlias + " - " + SX2->X2_NOME)
	
	// Abre a tabela, se esta ainda nao estiver aberta
	_lAbrAlias := .F.
	ChkFile(_cAlias,.F.)		
	If Select(_cAlias) <= 0
		_lAbrAlias := .T.
		If Select(_cAlias) <= 0
			AVISO(OemtoAnsi(STR0030),OemToAnsi(STR0032) + _cAlias,{"OK"})
			//"ERRO" # "Problemas com a abertura da tabela "
		Endif
		Loop
	Endif
	
	// Pega a estrutura do Arquivo
	DbSelectArea(_cAlias)
	_aEstruArq := DbStruct()
	// Verifica se tabela tem os campos MSEXP e MSIMP
	_lMsExp := _lMsImp := .F.
	For _nC := 1 To Len(_aEstruArq)
		If "MSEXP" $ AllTrim(_aEstruArq[_nC,1])
			_lMsExp := .T.
		Endif
		If "MSIMP" $ AllTrim(_aEstruArq[_nC,1])
			_lMsImp := .T.
		Endif
	Next
	
	If !_lMsImp .Or. !_lMsExp
		AVISO(OemToAnsi(STR0030),OemToAnsi(STR0033),{"OK"})
		//"ERRO" # "Tabela " + _cAlias + " nao possui os campos MSEXP e MSIMP"
		Loop
	Endif
	
	// Disponibiliza os registros deletados
	SET(11,"OFF") // SET DELETED OFF
	
	// Cria tabela a ser gravada em \enviar
	_cArqTrc := "\ENVIAR\" + Substr(_cAlias,2,2) + _cSufixo + "." + IIF(Left(_cAlias,1)=="P","TRE","TRF")
	If File(_cArqTrc)
		kMoveArq(_cArqTrc,"\NaoEnviados\")
		If File(_cArqTrc)
			Ferase(_cArqTrc)
		Endif
	Endif
	
	DbSelectArea(_cAlias)
	&(_cAlias)->(DbGoTop())
	
	COPY STRUCTURE TO &(_cArqTrc)
	USE &(_cArqTrc) ALIAS "TRC" NEW EXCLUSIVE
	ZAP
	
	// Define nome dos campos de exportacao
	If Left(_cAlias,1) == "P"
		_cCpoFil := _cAlias + "_FILIAL"
		_cCpoExp := _cAlias + "_MSEXP"
		_cCpoImp := _cAlias + "_MSIMP"
	Else
		_cCpoFil := Right(_cAlias,2) + "_FILIAL"
		_cCpoExp := Right(_cAlias,2) + "_MSEXP"
		_cCpoImp := Right(_cAlias,2) + "_MSIMP"
	Endif
	
	// Inicia a exportacao dos registros em que o campo ???_MSEXP e ???_MSIMP estiverem em branco
	DbSelectArea(_cAlias)
	DbGoTop()
	
	While !&(_cAlias)->(Eof())

		If 	( xFilial(_cAlias) == &(_cCpoFil)) .And.; 	// Exporta somente registros da filial ou todos caso a tabela for compartilhada
			( &(_cCpoExp) == DTOS(_dData) )    .And.; 	// Se o campo _MSEXP for igual a data informada para selecao
			( &(_cCpoImp) < &(_cCpoExp))		 		// E se o campo _MSIMP for menor que o campo _MSEXP
			
			// Exporta registro para o arquivo temporario
			If RecLock("TRC",.T.)
				For _nJ := 1 To Len(_aEstruArq)
					// Nao grava conteudo de campo
					// Pega conteudo do Campo
					dbSelectArea(_cAlias)
					_cCampo    := AllTrim(_aEstruArq[_nJ,1])      		   // Campo - Exemplo: E1_NUM
					_cConteudo := &(_cCampo)				  						// Conteudo do campo - Exemplo : 000001
					// Grava o conteudo do campo no arquivo temporario
					DbSelectArea("TRC")
					Replace &("TRC->"+_cCampo) with _cConteudo
				Next
				// Libera registro
				MsUnlock()
			Endif
			
			// Se o registro estiver deletado, marca como deletado no TRC
			DbSelectArea(_cAlias)
			If Deleted()
				DbSelectArea("TRC") 
				If RecLock("TRC",.F.)
					Delete
					MsUnlock()
				Endif
			Endif
			DbCommit()
		Endif
		
		DbSelectArea(_cAlias)
		&(_cAlias)->(DbSkip())
	End
	
	// Fecha arquivo temporario
	DbSelectArea("TRC")
	If TRc->(RecCount()) > 0
		AADD(_aArqExp,_cArqTrc)    
		If !Empty(_xArqZip)
   		_xArqZip += ", " 
      Endif
      _xArqZip += _cArqTrc
		_lApaga := .F.
	Else
		_lApaga := .T.
	Endif
	DbSelectArea("TRC")
	TRC->(DbCloseArea())
	
	If _lApaga
		Ferase(_cArqTrc)
	Endif
	
	// Fecha arquivo do alias, se este foi aberto
	If _lAbrAlias
		DbSelectArea(_cAlias)
		(_cAlias)->(dbCloseArea())
	Endif
	
	SET(11,"ON") // SET DELETED ON
Next

// Gera arquivo MZP (compactando o movimento)
If Len(_aArqExp) > 0
	_cArqZip := "\ENVIAR\RE" + _cSufixo + ".MZP"
	If File(_cArqZip)
		// Renomeia o arquivo
		_cExt := "001"
		_cRen := Left(_cArqZip,Len(_cArqZip)-3)+_cExt
		While File(_cRen)
			_cExt := Soma1(_cExt)
			_cRen := Left(_cArqZip,Len(_cArqZip)-3)+_cExt
		End
		__CopyFile(_cArqZip,_cRen)
		// Apaga o arquivo
		Ferase(_cArqZip)
	Endif
	
	_nZip := 1
	IncProc(OemToAnsi(STR0048) + _cArqZip) // "Compactando em "
	
	While .T.
		_lRes := MSCOMPRESS(_aArqExp,_cArqZip,"")
		If File(_cArqZip)
			// Exclui os arquivos compactados
			For _nE := 1 To Len(_aArqExp)
				Ferase(_aArqExp[_nE])
			Next
			Exit
		Endif
		_nZip++
		If _nZip > 10
			Exit
		Endif
	End
	
	// Verifica se arquivo foi gerado
	If File(_cArqZip)
		_cArqMov := _cArqZip
	Else
		_cArqMov := _xArqZip
	Endif
	
	// Envia e-mail
	//"Enviando e-mail da movimentacao encontrada..." # "Aguarde..."
	LjMsgRun(OemtoAnsi(STR0034),OemToAnsi(STR0035),{||ReEnvMov()})

	Ferase(_cArqZip)	
	
Else
	AVISO(OemtoAnsi(STR0036),OemToAnsi(STR0037)+"(" + DTOC(_dData) + ")",{"OK"})
	//"Sem Registros" # "Nao foram encontrados registros exportados neste dia "
Endif

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReEnvMov  บAutor  ณMarcelo L. Hruschka บ Data ณ  06/30/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEnvia o arquivo MZP gerado a partir de uma data de movimentoบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS		                                          		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReEnvMov(aAttach)
//Local cCont    := 0
Local lFinal   := .F.
Local nTenta   := GetNewPar("MV_KMTDIAL",5) // Usar o mesmo numero de tentativas de conexao dial-up para o reenvio
                       
cAssunto := "KDK-001 - " + AllTrim(STR0002) + " " //"KDK-001 - Atualizacoes (re-envio) - "
cAssunto += UPPER(_cArqMov)

nTenta   := If(nTenta<1,1,nTenta)

// Conecta a internet, caso esteja configurado no cadastro de discadores
// Caso nao exista conexao, subtende-se que a conexao sera via speedy
_lConect := .F.
If KExDialUp()
   _lConect:= kConect()
Endif

MontaMailCc()

// Tenta enviar o email, pelo menos umas 10 vezes
While nTenta > 0
	lRet := KSendMail(cAccount,cPass,cServer,cFrom,cEmail,cAssunto,cMensagem,_cArqMov,cEmailCc,cEmailBcc,.T.)

	If lRet
		lFinal := .T.
		Exit
	Endif
	
	nTenta--
	
	//cCont++
	//If cCont > 10
	//	Exit
	//Endif
End

If !lFinal
	AVISO(OemToAnsi(STR0038),OemtoAnsi(STR0039),{"OK"})
	//"Erro no envio" # "Nenhum arquivo foi enviado. Verifique!"
Else
	AVISO(OemtoAnsi(STR0040),OemtoAnsi(STR0041),{"OK"})
	//"Envio OK" # "Todos arquivos selecionados foram enviados com sucesso!"
	_oEnvio:End()
Endif

If _lConect
   kDisconect()
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReEnvSel  บAutor  ณMarcelo L. Hruschka บ Data ณ  06/30/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEnvia os arquivo selecionados na lista.							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS		                                            		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReEnvSel()

Local lFinal:= .F.

// Conecta a internet, caso esteja configurado no cadastro de discadores
// Caso nao exista conexao, subtende-se que a conexao sera via speedy
_lConect := .F.
If PD9->(RecCount()) > 0
   _lConect:= kConect()
Endif

MontaMailCc()

MontaDir("\ANEXO\")

_nEnviado := 0   // Quantidade emails enviados
_nMark    := 0   // Quantidade de arquivos selecionados

DbSelectArea("TRB")
_nRecno   := 0

TRB->(DbGoTop())
While !TRB->(Eof())
	If Marked("T_OK")
		_nMark++
		cCont   := 0
		lFinal  := .F.
		cArq := AllTrim(TRB->T_ARQUIVO)
		aAttach := "\ANEXO\"+Left(cArq,Len(cArq)-3)+"MZP"
		__CopyFile("\ENVIADOS\"+cArq,aAttach)
		cAssunto := "KDK-001 - " + AllTrim(STR0002) + " "	//"KDK-001 - Atualizacoes (re-envio) - "
		cAssunto += Left(cArq,Len(cArq)-3)+"MZP"
		If !File(aAttach)
			TRB->(DbSkip())
			Loop
		Endif
		
		// Tenta enviar o email, pelo menos umas 10 vezes
		While .T.
			lRet := KSendMail(cAccount,cPass,cServer,cFrom,cEmail,cAssunto,cMensagem,aAttach,cEmailCc,cEmailBcc,.T.)
			If lRet
				lFinal := .T.
				Exit
			Endif
			cCont++
			If cCont > 10
				Exit
			Endif
		End
		
		If lFinal
			_nEnviado++
		Endif
		
		// Apaga arquivo da pasta \TEMP
		Ferase(aAttach)
	Endif
	
	TRB->(DbSkip())
End

If _nEnviado <> _nMark
	TRB->(DbGoTo(_nRecno))
	oMark:oBrowse:Refresh()
	If _nEnviado > 0
		AVISO(OemtoAnsi(STR0042),OemtoAnsi(STR0043),{"OK"})
		//"Faltou enviar" # "Algum(ns) arquivos podem nao ter sido enviados. Verifique!"
	Else
		AVISO(OemToAnsi(STR0038),OemtoAnsi(STR0039),{"OK"})
		//"Erro no envio" # "Nenhum arquivo foi enviado. Verifique!"
	Endif
Else
	AVISO(OemToAnsi(STR0040),OemtoAnsi(STR0041),{"OK"})
	//"Envio OK" # "Todos arquivos selecionados foram enviados com sucesso!"
	_oEnvio:End()
Endif

If _lConect 
   kDisconect()
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValData   บAutor  ณMarcelo L. Hruschka บ Data ณ  06/30/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a digitacao da data e exibe mensagem quando for sele-บฑฑ
ฑฑบ          ณcionado algum arquivo, pois so podera ser digitado a data   บฑฑ
ฑฑบ          ณquando nao for selecionado nenhum arquivo.						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS		                                            		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValData()

Local _lRet := .F.

If Empty(_dData)
	_lRet := .T.
Else
	// Verifica se foi escolhido algum arquivo
	DbSelectArea("TRB")
	_nRecno := TRB->(Recno())
	_nMark  := 0
	TRB->(DbGoTop())
	While !TRB->(Eof())
		If Marked("T_OK")
			_nMark++
			If RecLock("TRB",.F.)
				Replace T_OK with Space(2)
				TRB->(MsUnlock())
			Endif
		Endif
		TRB->(DbSkip())
	End
	TRB->(DbCommit())
	TRB->(DbGoTo(_nRecno))
	oMark:oBrowse:Refresh()
	If _nMark > 0
		AVISO(OemtoAnsi(STR0044),OemtoAnsi(STR0045) + OemtoAnsi(STR0046) + 	OemToAnsi(STR0047),{"OK"})
		//"Arquivos" # "Quando for informado uma data, nao sera possivel escolher os arquivos. Caso deseje "
		//"selecionar arquivo, apague o valor informado na data! Os arquivos selecinados foram desmarcados"
		//" para que possa ser gerado um novo arquivo de movimento com a data informada."
	Endif
	_lRet := .T.
Endif

Return(_lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณMontaMailCCบAutor  ณMarcelo L. Hruschka บ Data ณ  06/30/03  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณMonta variavel cEmailCc, com os emails adicionais digitados.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS		                                            		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaMailCc()

cEmailCc := AllTrim(cEmailCc)

// Email 1
If !Empty(_cMail1)
   If !Empty(cEmailCc)
      cEmailCc += ", "
   Endif
   cEmailCc += _cMail1
Endif

// Email 2
If !Empty(_cMail2)
   If !Empty(cEmailCc)
      cEmailCc += ", "
   Endif
   cEmailCc += _cMail2
Endif

// Email 3
If !Empty(_cMail3)
   If !Empty(cEmailCc)
      cEmailCc += ", "
   Endif
   cEmailCc += _cMail3
Endif

// Email 4
If !Empty(_cMail4)
   If !Empty(cEmailCc)
      cEmailCc += ", "
   Endif
   cEmailCc += _cMail4
Endif

// Retorna, pois a variavel cEmailCc e private
Return