#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJST.CH"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁUPDLOJ    ╨Autor  ЁMicrosiga           ╨ Data Ё  11/03/09   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё UPD UNIFICADO SIGALOJA UPDS APARTIR DE JANEIRO DE 2009     ╨╠╠ 
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Main Function UPDLOJST()

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
                                    
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

//"Deseja efetuar a atualizacao do DicionАrio? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionАrios e da Base de Dados antes da atualizaГЦo para eventuais falhas de atualizaГЦo !"
//"AtenГЦo"
lHistorico 	:= MsgYesNo(OemToAnsi(STR0001), OemToAnsi(STR0002))
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0003)

ACTIVATE WINDOW oMainWnd ;                                                               //"Aguarde , processando preparaГЦo dos arquivos"
	ON INIT If(lHistorico,(Processa({|lEnd| ProcDic(@lEnd)},OemToAnsi(STR0004),OemToAnsi(STR0005),.F.) , Final(OemToAnsi(STR0006))),oMainWnd:End())
																	//"Processando"		                                    //"AtualizaГЦo efetuada!"
	
Return Nil

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁProcDic   Ё Autor ЁMicrosiga S/A          Ё Data Ё16/04/2008Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Funcao de processamento da gravacao dos arquivos           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SigaLoja                                                   Ё╠╠
╠╠юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Static Function ProcDic(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc(OemToAnsi(STR0007)) //"Verificando integridade dos dicionАrios...."
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,,,'FRT')
			nModulo := 04 //SIGACOM
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			ProcRegua(8)  

			//зддддддддддддддддддддддддддддддддддддд©
			//ЁAtualiza o dicionario de dados (SX3) Ё
			//юддддддддддддддддддддддддддддддддддддды
			IncProc(OemToAnsi(STR0008)) //"An4alisando Dicionario de Dados..."

			ModAtuSX1()
			ModAtuSX2()
			cTexto += ModAtuSX3()
			ModAtuSX5()
			ModAtuSX6()
			ModAtuSXB()
			ModAtuSIX()			
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi(STR0009)+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					//"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " + ". Verifique a integridade do dicionario e da tabela." + "Continuar"
					Aviso(STR0002 + STR0010+ aArqUpd[nx] + STR0011,{STR0012},2)
					cTexto += STR0013+aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0014+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0006 From 3,0 to 340,417 PIXEL //"Atualizacao efetuada."
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁModAtuSX1  ЁAutor  Ё Vendas Cliente       Ё Data Ё 18/03/08 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Efetua a manutenГЦo da tabela SX1                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё GenИrico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function ModAtuSX1()
Local aHelpPor := {}					//Array com o Help do PutSx1
Local aHelpEsp := {}					//Array com o Help do PutSx1
Local aHelpIng := {}					//Array com o Help do PutSx1

Aadd(aHelpPor,STR0021) //"Digite inicio data de emissao"
Aadd(aHelpEsp,STR0021) //"Digite inicio data de emissao"
Aadd(aHelpIng,STR0021)	 //"Digite inicio data de emissao"

PutSx1("LJR131"		,	"01"	,	STR0026	,	STR0026	,	; //"De Data"###"De Fecha"
		STR0026	,	"mv_par01",	"D"			,	8			,	;
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par01"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor,STR0027) //"Digite termino data de emissao"
Aadd(aHelpEsp,STR0027) //"Digite termino data de emissao"
Aadd(aHelpIng,STR0027)	 //"Digite termino data de emissao"

PutSx1("LJR131"		,	"02"	,	STR0028	,	STR0028	,	; //"Ate Data"###"A Fecha"
		STR0028		,	"mv_par02",	"D"			,	8			,	; //"To Date"
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par02"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor,"STR0029") //"Digite o nЗmero da nota inicial"
Aadd(aHelpEsp,"STR0029") //"Digite o nЗmero da nota inicial"
Aadd(aHelpIng,"STR0029")	 //"Digite o nЗmero da nota inicial"

PutSx1("LJR131"		,	"03"	,	STR0030		,	STR0030	,	; //"NF de"###"NF de"
		STR0030		,	"mv_par03",	"C"			,	9			,	; //"NF de"
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par03"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor,STR0031) //"Digite o nЗmero da serie inicial"
Aadd(aHelpEsp,STR0031) //"Digite o nЗmero da serie inicial"
Aadd(aHelpIng,STR0031)	 //"Digite o nЗmero da serie inicial"

PutSx1("LJR131"		,	"04"	,	STR0032	,	STR0032	,	; //"Serie de"###"Serie de"
		STR0032	,"mv_par04" ,	"C"			,	3			,	; //"Serie de"
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par04"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor,STR0033) //"Digite o nЗmero da nota final"
Aadd(aHelpEsp,STR0033) //"Digite o nЗmero da nota final"
Aadd(aHelpIng,STR0033)	 //"Digite o nЗmero da nota final"

PutSx1("LJR131"		,	"05"	,	STR0034	,	STR0034	,	; //"NF ate"###"NF ate"
		STR0034	,	"mv_par05",	"C"			,	9			,	; //"NF ate"
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par05"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor,STR0035) //"Digite o nЗmero da serie final"
Aadd(aHelpEsp,STR0035) //"Digite o nЗmero da serie final"
Aadd(aHelpIng,STR0035)	 //"Digite o nЗmero da serie final"

PutSx1("LJR131"		,	"06"	,	STR0036	,	STR0036	,	; //"Serie ate"###"Serie ate"
		STR0036	,"mv_par06" ,	"C"			,	3			,	; //"Serie ate"
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par06"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					


//"Digite o cliente para a nota"
Aadd(aHelpPor,STR0020) //"Digite o cliente para a nota"
Aadd(aHelpEsp,STR0020) //"Digite o cliente para a nota"
Aadd(aHelpIng,STR0020)	 //"Digite o cliente para a nota"

//здддддддддддддддддд©
//ЁInclui a pergunta Ё
//юдддддддддддддддддды
//"Cliente    ?"
PutSx1("LJR131"  	,   "07"   	,   STR0025	,   STR0025		,	; //"Cliente    ?"###"Cliente    ?"
		STR0025	,"Mv_par07"	,	"C"		,	6			,	; //"Cliente    ?"
		0		,	0		,	"G"		,""				,	;
		"SA1"	,	""		,	""		,"Mv_par07"		,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

//"Digite a loja para a nota"
Aadd(aHelpPor,STR0024) //"Digite a loja para a nota"
Aadd(aHelpEsp,STR0024) //"Digite a loja para a nota"
Aadd(aHelpIng,STR0024)	 //"Digite a loja para a nota"

//здддддддддддддддддддддддддд©
//ЁInclui a segunda pergunta Ё
//юдддддддддддддддддддддддддды
//"Loja       ?"
PutSx1("LJR131"  	,   "08"   	,   STR0023	,   STR0023		,	; //"Loja       ?"###"Loja       ?"
		STR0023	,"Mv_par08"	,	"C"		,	2			,	; //"Loja       ?"
		0		,	0		,	"G"		,	""			,	;
		""		,	""		,	""		,"Mv_par08"		,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)


aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor,STR0022) //"Gerar ou estornar NF s/Cupom."
Aadd(aHelpEsp,STR0022) //"Gerar ou estornar NF s/Cupom."
Aadd(aHelpIng,STR0022) //"Gerar ou estornar NF s/Cupom."

//здддддддддддддддддддддддддд©
//ЁInclui a segunda pergunta Ё
//юдддддддддддддддддддддддддды
PutSx1("LJR131"  		,   "09"   	,   STR0017	,   STR0017		,	; //"Processo"###"Processo"
		STR0017	,"Mv_par09"	,	"N"		,	1			,	; //"Processo"
		0		,	1		,	"C"		,	""			,	;
		""		,	""		,	"S"		,"Mv_par09"		,	;
		STR0018 ,	STR0018,	STR0018,	""			,	; //"Gerar"###"Gerar"###"Gerar"
		STR0019,	STR0019,"Estornar",	""			,	; //"Estornar"###"Estornar"
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor, STR0050) //"Informe o primeiro vale presente a ser gerado"
Aadd(aHelpIng, STR0050) //"Informe o primeiro vale presente a ser gerado"
Aadd(aHelpEsp, STR0050) //"Informe o primeiro vale presente a ser gerado"
PutSx1("LJA830","01","Vale Inicial","Vale Inicial","Vale Inicial","MV_CH1","C",15,0,0,"G"," "," "," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpIng,aHelpEsp)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor, STR0051) //"Informe o Зltimo vale presente a ser gerado."
Aadd(aHelpIng, STR0051) //"Informe o Зltimo vale presente a ser gerado."
Aadd(aHelpEsp, STR0051) //"Informe o Зltimo vale presente a ser gerado."
PutSx1("LJA830","02","Vale Final","Vale Final","Vale Final","MV_CH2","C",15,0,0,"G"," "," "," "," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpIng,aHelpEsp)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					                                

Aadd(aHelpPor, STR0052) //"Informe o produto associado ao vales presentes que deseja gerar."
Aadd(aHelpIng, STR0052) //"Informe o produto associado ao vales presentes que deseja gerar."
Aadd(aHelpEsp, STR0052) //"Informe o produto associado ao vales presentes que deseja gerar."
PutSx1("LJA830","03","Produto","Produto","Produto","MV_CH3","C",15,0,0,"G","Lj830VlPro()","SB1"," "," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpIng,aHelpEsp)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor, STR0053) //"Informe o valor de face dos vales presentes que deseja gerar."
Aadd(aHelpIng, STR0053) //"Informe o valor de face dos vales presentes que deseja gerar."
Aadd(aHelpEsp, STR0053) //"Informe o valor de face dos vales presentes que deseja gerar."
PutSx1("LJA830","04","Valor","Valor","Valor","MV_CH4","N",10,2,0,"G","Lj830VlVal(MV_PAR03, MV_PAR04)"," "," "," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpIng,aHelpEsp)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor, STR0054) //"Informe a loja detentora dos vales presentes que deseja gerar."
Aadd(aHelpIng, STR0054) //"Informe a loja detentora dos vales presentes que deseja gerar."
Aadd(aHelpEsp, STR0054) //"Informe a loja detentora dos vales presentes que deseja gerar."
PutSX1("LJA830","05","Loja","Loja","Loja","MV_CH5","C",6,0,0,"G"," ","SLJ"," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpIng,aHelpEsp)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor, STR0055) //"Informe a data de inМcio da vigЙncia dos vales presentes que deseja gerar."
Aadd(aHelpIng, STR0055) //"Informe a data de inМcio da vigЙncia dos vales presentes que deseja gerar."
Aadd(aHelpEsp, STR0055) //"Informe a data de inМcio da vigЙncia dos vales presentes que deseja gerar."
PutSX1("LJA830","06","InМcio Vig.","InМcio Vig.","InМcio Vig.","MV_CH6","D",8,0,0,"G"," "," "," "," ","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpIng,aHelpEsp)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor, STR0056) //"Informe a data de termino da vigЙncia dos vales presentes que deseja gerar."
Aadd(aHelpIng, STR0056) //"Informe a data de termino da vigЙncia dos vales presentes que deseja gerar."
Aadd(aHelpEsp, STR0056) //"Informe a data de termino da vigЙncia dos vales presentes que deseja gerar."
PutSX1("LJA830","07","Termino Vig.","Termino Vig.","Termino Vig.","MV_CH7","D",8,0,0,"G"," "," "," "," ","mv_par07"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpIng,aHelpEsp)




Return .T.


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁModAtuSX2  ЁAutor  Ё Vendas Cliente       Ё Data Ё 18/03/08 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Efetua a manutenГЦo da tabela SX2                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё GenИrico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function ModAtuSX2()
Local aSX2   := {}							//Array que contem as informacoes das tabelas
Local aEstrut:= {}							//Array que contem a estrutura da tabela SX2
Local i      := 0							//Contador para laco
Local j      := 0							//Contador para laco
Local cTexto := ''							//Retorno da funcao, sera utilizado pela funcao chamadora
Local cAlias := ''     						//Nome da tabela
Local cPath									//String para caminho do arquivo 
Local cNome									//String para nome da empresa e filial

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG",;
			"X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_UNICO","X2_PYME"}

dbSelectArea("SX2")
SX2->(DbSetOrder(1))	
MsSeek("SA1") //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)  

/******************************************************************************************
* Adiciona as informacoes das tabelas num array, para trabalho posterior
*******************************************************************************************/
aAdd(aSX2,{	"MDL",; 								//Chave
			cPath,;									//Path
			"MDL"+cNome,;							//Nome do Arquivo
			STR0037,;						//Nome  //"Cupom vs. Nf Cupom"
			STR0037,;						//Nome ENG //"Cupom vs. Nf Cupom"
			STR0037,;						//Nome SPA //"Cupom vs. Nf Cupom"
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;				//Unico
			"S"})									//Pyme
		
aAdd(aSX2,{	"SLZ",; 								//Chave
			cPath,;									//Path
			"SLZ"+cNome,;							//Nome do Arquivo
			"PBM",;									//Nome 
			"PBM",;									//Nome ENG
			"PBM",;									//Nome SPA
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"SLZ_CODIGO",;							//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"MDD",; 								//Chave
			cPath,;									//Path
			"MDD"+cNome,;							//Nome do Arquivo
			"Vales Presentes",;						//Nome 
			"Vales Presentes",;						//Nome ENG
			"Vales Presentes",;						//Nome SPA
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"MDD_FILIAL+MDD_CODIGO",;				//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"MDI",; 								//Chave
			cPath,;									//Path
			"MDI"+cNome,;							//Nome do Arquivo
			"Monitoramento das Vendas",;			//Nome 
			"Monitoramento das Vendas",;			//Nome ENG
			"Monitoramento das Vendas",;			//Nome SPA
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;									//Unico
			"S"})									//Pyme
			
aAdd(aSX2,{	"MDJ",; 								//Chave
			cPath,;									//Path
			"MDJ"+cNome,;							//Nome do Arquivo
			"Ncc Pendente",;						//Nome 
			"Ncc Pendente",;						//Nome ENG
			"Ncc Pendente",;						//Nome SPA
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;									//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"MDK",; 								//Chave
			cPath,;									//Path
			"MDK"+cNome,;							//Nome do Arquivo
			"Itens da Ncc Pendente",;				//Nome 
			"Itens da Ncc Pendente",;				//Nome ENG
			"Itens da Ncc Pendente",;				//Nome SPA
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;									//Unico
			"S"})						

Aadd(aSX2,{"MDM",;										//X2_CHAVE
	"",;												//X2_PATH
	"MDM"+cEmpAnt+"0",;									//X2_ARQUIVO
	"Log. de Titulos Baixados",;						//X2_NOME
	"Log. de Titulos Baixados",;						//X2_NOMESPA
	"Log. de Titulos Baixados",;						//X2_NOMEENG
	0,;													//X2_DELETE			
	"C",;												//X2_MODO
	"",;												//X2_TTS
	"",;												//X2_ROTINA
	"MDM_FILIAL + MDM_BXFILI + MDM_PREFIX + MDM_NUM + MDM_PARCEL + MDM_TIPO + MDM_SEQ + MDM_LOTE",;	  	//X2_UNICO
	"S"})												//X2_PYME


Aadd(aSX2,{"MDN",;										//X2_CHAVE
			"",;												//X2_PATH
			"MDN"+cEmpAnt+"0",;									//X2_ARQUIVO
			"Log. de Titulos Gerados",;							//X2_NOME
			"Log. de Titulos Gerados",;							//X2_NOMESPA
			"Log. de Titulos Gerados",;							//X2_NOMEENG
			0,;													//X2_DELETE				
			"C",;												//X2_MODO
			"",;												//X2_TTS
			"",;												//X2_ROTINA	
			"MDN_FILIAL + MDN_LOTE + MDN_GRFILI + MDN_PREFIX + MDN_NUM + MDN_PARCEL + MDN_TIPO",;	  	//X2_UNICO
			"S"})												//X2_PYME
		
	

ProcRegua(Len(aSX2))

/******************************************
Realiza a inclusao das tabelas
*******************************************/
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If SX2->( !dbSeek(aSX2[i,1]) )
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.) //Adiciona registro
			For j:=1 To Len(aSX2[i])
				Conout("i:" + cValToChar(i))
				Conout("j:" + cValToChar(j))				
				Conout("aEstrut" + aEstrut[j])
				If FieldPos(aEstrut[j]) > 0
					Conout("aSX2" + cValtoChar(aSX2[i,j]))
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			MsUnLock()
			IncProc(STR0038) //"Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next i

Return cTexto

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁModAtuSX3 Ё Autor ЁMicrosiga S/A          Ё Data Ё06/09/2007Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Funcao de processamento da gravacao do SX3 - Campos        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SigaLoja                                                   Ё╠╠
╠╠юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Static Function ModAtuSX3()
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cLogAlias      := ''
Local cOrdem		 := ""
Local nTamE1Num		 := TamSX3("E1_NUM")[1]
Local aSX3C			 := {}
Local nX			 := 0

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo valores para USADO e RESERV           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды

SX3->( dbSetOrder(2) )
SX3->( dbSeek( "A1_COD" ) )
cUsadoKey	:= SX3->X3_USADO
cReservKey	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_NOME" ) )
cUsadoObr	:= SX3->X3_USADO
cReservObr	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_INSCRM" ) )
cUsadoOpc	:= SX3->X3_USADO
cReservOpc	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_FILIAL" ) )
cUsadoNao	:= SX3->X3_USADO
cReservNao	:= SX3->X3_RESERV

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"		,;
			"X3_IDXSRV"		,"X3_ORTOGRA"	,"X3_IDXFLD"	, "X3_CONDSQL"	, "X3_CHKSQL"	}
								   	
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela SL1 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL1"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L1_NUMFRT"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SL1             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SL1",;												//Arquivo
				cOrdem,;				  							//Ordem
				"L1_NUMFRT",;		   								//Campo
				"C",;				   								//Tipo
				6,;						 							//Tamanho
				0,;					 								//Decimal
				"Orc.FrontLoj",;									//Titulo
				"N Presup FRT",;									//Titulo SPA
				"Budget FRT  ",;									//Titulo ENG
				"Numero Orcam FrontLoja   ",;						//Descricao
				"No. del Presupuesto FRT  ",;						//Descricao SPA
				"Budget Number FRT        ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"S",;					 							//BROWSE
				"V",;												//VISUAL
				"R",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
Endif		

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela SLQ Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLQ"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLQ"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LQ_NUMFRT"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLQ             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SLQ",;												//Arquivo
				cOrdem,;				  							//Ordem
				"LQ_NUMFRT",;		   								//Campo
				"C",;				   								//Tipo
				6,;						 							//Tamanho
				0,;					 								//Decimal
				"Orc.FrontLoj",;									//Titulo
				"N Presup FRT",;									//Titulo SPA
				"Budget FRT  ",;									//Titulo ENG
				"Numero Orcam FrontLoja   ",;						//Descricao
				"No. del Presupuesto FRT  ",;						//Descricao SPA
				"Budget Number FRT        ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"S",;					 							//BROWSE
				"V",;												//VISUAL
				"R",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
Endif		

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela SL2 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL2"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL2"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L2_NUMORIG"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SL2             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SL2",;												//Arquivo
				cOrdem,;				  							//Ordem
				"L2_NUMORIG",;		   								//Campo
				"C",;				   								//Tipo
				6,;						 							//Tamanho
				0,;					 								//Decimal
				"Orc.Original",;									//Titulo
				"Presup.Orig.",;									//Titulo SPA
				"Orig.Budget ",;									//Titulo ENG
				"Numero Orcamento Original",;						//Descricao
				"Nro. Presupuesto Original",;						//Descricao SPA
				"Original Budget Number   ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
				"V",;												//VISUAL
				"R",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
Endif		

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela SLR Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLR"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLR"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LR_NUMORIG"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLR             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SLR",;												//Arquivo
				cOrdem,;				  							//Ordem
				"LR_NUMORIG",;		   								//Campo
				"C",;				   								//Tipo
				6,;						 							//Tamanho
				0,;					 								//Decimal
				"Orc.Original",;									//Titulo
				"Presup.Orig.",;									//Titulo SPA
				"Orig.Budget ",;									//Titulo ENG
				"Numero Orcamento Original",;						//Descricao
				"Nro. Presupuesto Original",;						//Descricao SPA
				"Original Budget Number   ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
				"V",;												//VISUAL
				"R",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
Endif		

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela SL2 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL2"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL2"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L2_DOCPED"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SL2             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SL2",;												//Arquivo
				cOrdem,;				  							//Ordem
				"L2_DOCPED",;		   								//Campo
				"C",;				   								//Tipo
				9,;						 							//Tamanho
				0,;					 								//Decimal
				"Nota Fiscal ",;									//Titulo
				"Factura     ",;									//Titulo SPA
				"Invoice     ",;									//Titulo ENG
				"Numero da Nota Fiscal    ",;						//Descricao
				"Numero de la Factura     ",;						//Descricao SPA
				"Invoice Number           ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"",;					 							//BROWSE
				"",;												//VISUAL
				"",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
Endif		

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela SLR Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLR"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLR"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LR_DOCPED"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLR             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SLR",;												//Arquivo
				cOrdem,;				  							//Ordem
				"LR_DOCPED",;		   								//Campo
				"C",;				   								//Tipo
				9,;						 							//Tamanho
				0,;					 								//Decimal
				"Nota Fiscal ",;									//Titulo
				"Factura     ",;									//Titulo SPA
				"Invoice     ",;									//Titulo ENG
				"Numero da Nota Fiscal    ",;						//Descricao
				"Numero de la Factura     ",;						//Descricao SPA
				"Invoice Number           ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"",;					 							//BROWSE
				"",;												//VISUAL
				"",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
Endif		

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela SL2 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL2"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL2"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L2_SERPED"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SL2             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SL2",;												//Arquivo
				cOrdem,;				  							//Ordem
				"L2_SERPED",;		   								//Campo
				"C",;				   								//Tipo
				3,;						 							//Tamanho
				0,;					 								//Decimal
				"Serie       ",;									//Titulo
				"Serie Fact. ",;									//Titulo SPA
				"Inv.Series  ",;									//Titulo ENG
				"Serie da Nota Fiscal     ",;						//Descricao
				"Serie de la Factura      ",;						//Descricao SPA
				"Invoice Series           ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
				"",;												//VISUAL
				"",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
Endif		

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela SLR Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLR"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLR"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LR_SERPED"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLR             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SLR",;												//Arquivo
				cOrdem,;				  							//Ordem
				"LR_SERPED",;		   								//Campo
				"C",;				   								//Tipo
				3,;						 							//Tamanho
				0,;					 								//Decimal
				"Serie       ",;									//Titulo
				"Serie Fact. ",;									//Titulo SPA
				"Inv.Series  ",;									//Titulo ENG
				"Serie da Nota Fiscal     ",;						//Descricao
				"Serie de la Factura      ",;						//Descricao SPA
				"Invoice Series           ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
				"",;												//VISUAL
				"",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
Endif		

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela SLR Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("MDD"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MDD"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_FILIAL"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"01",;					  						//Ordem
				"MDD_FILIAL",;		   							//Campo
				"C",;				   							//Tipo
				2,;					 							//Tamanho
				0,;					 							//Decimal
				"Filial",;		  								//Titulo
				"Filial",;			 							//Titulo SPA
				"Filial",;		  								//Titulo ENG
				"Filial",;										//Descricao
				"Filial",;										//Descricao SPA
				"Filial",;										//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_CODIGO"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"02",;					  						//Ordem
				"MDD_CODIGO",;		   							//Campo
				"C",;				   							//Tipo
				15,;				 							//Tamanho
				0,;					 							//Decimal
				"Codigo Vale",;	  								//Titulo
				"Codigo Vale",;		 							//Titulo SPA
				"Codigo Vale",;	  								//Titulo ENG
				"Codigo do Vale Presente",;						//Descricao
				"Codigo do Vale Presente",;						//Descricao SPA
				"Codigo do Vale Presente",;						//Descricao ENG
				"",;											//Picture
				"ExistChav('MDD', M->MDD_CODIGO)",;				//VALID                  
				cUsadoKey,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservKey,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"Inclui",;										//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_PROD"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"03",;					  						//Ordem
				"MDD_PROD",;		   							//Campo
				"C",;				   							//Tipo
				15,;				 							//Tamanho
				0,;					 							//Decimal
				"Produto",;		  								//Titulo
				"Produto",;			 							//Titulo SPA
				"Produto",;		  								//Titulo ENG
				"Codigo do Produto",;							//Descricao
				"Codigo do Produto",;							//Descricao SPA
				"Codigo do Produto",;							//Descricao ENG
				"@!",;											//Picture
				"Lj830VlPro()",;								//VALID                  
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"SB1",;			 								//F3
				1,;												//NIVEL
				cReservObr,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_LOJA"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"04",;					  						//Ordem
				"MDD_LOJA",;		   							//Campo
				"C",;				   							//Tipo
				6,;					 							//Tamanho
				0,;					 							//Decimal
				"Loja",;		  								//Titulo
				"Loja",;			 							//Titulo SPA
				"Loja",;		  								//Titulo ENG
				"Loja do Vale Presente",;						//Descricao
				"Loja do Vale Presente",;						//Descricao SPA
				"Loja do Vale Presente",;						//Descricao ENG
				"",;											//Picture
				"ExistCpo('SLJ', M->MDD_LOJA)",;				//VALID                  
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"SLJ",;			 								//F3
				1,;												//NIVEL
				cReservObr,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_VALOR"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"05",;					  						//Ordem
				"MDD_VALOR",;		   							//Campo
				"N",;				   							//Tipo
				10,;					 						//Tamanho
				2,;					 							//Decimal
				"Valor",;		  								//Titulo
				"Valor",;			 							//Titulo SPA
				"Valor",;		  								//Titulo ENG
				"Valor do Vale Presente",;						//Descricao
				"Valor do Vale Presente",;						//Descricao SPA
				"Valor do Vale Presente",;						//Descricao ENG
				"@E 999,999.99",;								//Picture
				"Lj830VlVal(M->MDD_PROD, M->MDD_VALOR)",;		//VALID
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservObr,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"M->MDD_STATUS == '1'",;						//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_STATUS"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"06",;					  						//Ordem
				"MDD_STATUS",;		   							//Campo
				"C",;				   							//Tipo
				1,;					 							//Tamanho
				0,;					 							//Decimal
				"Status",;		  								//Titulo
				"Status",;			 							//Titulo SPA
				"Status",;		  								//Titulo ENG
				"Status do Vale Presente",;						//Descricao
				"Status do Vale Presente",;						//Descricao SPA
				"Status do Vale Presente",;						//Descricao ENG
				"",;											//Picture
				"Pertence('1234')",;							//VALID                  
				cUsadoObr,;						   				//USADO
				"'1'",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservObr,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"1=Ativo;2=Vendido;3=Recebido;4=Inativo",;		//CBOX
				"1=Ativo;2=Vendido;3=Recebido;4=Inativo",;		//CBOX SPA
				"1=Ativo;2=Vendido;3=Recebido;4=Inativo",;		//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_USUCAD"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"07",;					  						//Ordem
				"MDD_USUCAD",;		   							//Campo
				"C",;				   							//Tipo
				25,;				 							//Tamanho
				0,;					 							//Decimal
				"User Cad",;	  								//Titulo
				"User Cad",;		 							//Titulo SPA
				"User Cad",;	  								//Titulo ENG
				"Usuario Responsavel",;							//Descricao
				"Usuario Responsavel",;							//Descricao SPA
				"Usuario Responsavel",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoOpc,;						   				//USADO
				"cUserName",;			  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_DTINI"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"08",;					  						//Ordem
				"MDD_DTINI",;		   							//Campo
				"D",;				   							//Tipo
				8,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Inicio Vig",;	  								//Titulo
				"Inicio Vig",;		 							//Titulo SPA
				"Inicio Vig",;	  								//Titulo ENG
				"Inicio da vigencia",;							//Descricao
				"Inicio da vigencia",;							//Descricao SPA
				"Inicio da vigencia",;							//Descricao ENG
				"",;											//Picture
				"Vazio() .OR. Empty(M->MDD_DTFIM) .OR. M->MDD_DTINI <= M->MDD_DTFIM",;	//VALID
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservObr,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_DTFIM"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"09",;					  						//Ordem
				"MDD_DTFIM",;		   							//Campo
				"D",;				   							//Tipo
				8,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Fim Vig",;	  									//Titulo
				"Fim Vig",;		 								//Titulo SPA
				"Fim Vig",;	  									//Titulo ENG
				"Fim da vigencia",;								//Descricao
				"Fim da vigencia",;								//Descricao SPA
				"Fim da vigencia",;								//Descricao ENG
				"",;											//Picture
				"Vazio() .OR. Empty(M->MDD_DTINI) .OR. M->MDD_DTINI <= M->MDD_DTFIM",;	//VALID
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservObr,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_VEND"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"10",;					  						//Ordem
				"MDD_VEND",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Vendedor",;	  								//Titulo
				"Vendedor",;									//Titulo SPA
				"Vendedor",;	  								//Titulo ENG
				"Codigo do Vendedor",;							//Descricao
				"Codigo do Vendedor",;							//Descricao SPA
				"Codigo do Vendedor",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"SA3",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_DOCV"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"11",;					  						//Ordem
				"MDD_DOCV",;		   							//Campo
				"C",;				   							//Tipo
				9,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Doc Venda",;	  								//Titulo
				"Doc Venda",;									//Titulo SPA
				"Doc Venda",;	  								//Titulo ENG
				"Documendo de Venda",;							//Descricao
				"Documento de Venda",;							//Descricao SPA
				"Documento de Venda",;							//Descricao ENG
				"@!",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf
			
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_ESTV"))
//зддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualizando os campos da Tabela MDD             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддды
aAdd( aSX3,{"MDD",;											//Arquivo
			"12",;					  						//Ordem
			"MDD_ESTV",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Est Venda",;	  								//Titulo
			"Est Venda",;									//Titulo SPA
			"Est Venda",;	  								//Titulo ENG
			"Estacao da Venda",;							//Descricao
			"Estacao da Venda",;							//Descricao SPA
			"Estacao da Venda",;							//Descricao ENG
			"",;											//Picture
			"",;											//VALID
			cUsadoOpc,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservOpc,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"S",;					 						//BROWSE
			"V",;											//VISUAL
			"",;				   							//CONTEXT
			"",;											//OBRIGAT
			"",;											//VLDUSER
			"",;					   						//CBOX
			"",;											//CBOX SPA
			"",;											//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_PDVV"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"13",;					  						//Ordem
				"MDD_PDVV",;		   							//Campo
				"C",;				   							//Tipo
				10,;	  				 						//Tamanho
				0,;					 							//Decimal
				"PDV Venda",;	  								//Titulo
				"PDV Venda",;									//Titulo SPA
				"PDV Venda",;	  								//Titulo ENG
				"PDV da Venda",;								//Descricao
				"PDV da Venda",;								//Descricao SPA
				"PDV da Venda",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_DATAV"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"14",;					  						//Ordem
				"MDD_DATAV",;		   							//Campo
				"D",;				   							//Tipo
				8,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Data Venda",;	  								//Titulo
				"Data Venda",;									//Titulo SPA
				"Data Venda",;	  								//Titulo ENG
				"Data da Venda",;								//Descricao
				"Data da Venda",;								//Descricao SPA
				"Data da Venda",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_HORAV"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"15",;					  						//Ordem
				"MDD_HORAV",;		   							//Campo
				"C",;				   							//Tipo
				5,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Hora Venda",;	  								//Titulo
				"Hora Venda",;									//Titulo SPA
				"Hora Venda",;	  								//Titulo ENG
				"Hora da Venda",;								//Descricao
				"Hora da Venda",;								//Descricao SPA
				"Hora da Venda",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_CLIV"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"16",;					  						//Ordem
				"MDD_CLIV",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Cliente Venda",;  								//Titulo
				"Cliente Venda",;								//Titulo SPA
				"Cliente Venda",;  								//Titulo ENG
				"Cliente da Venda",;							//Descricao
				"Cliente da Venda",;							//Descricao SPA
				"Cliente da Venda",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"SA1",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_LJCLIV"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"17",;					  						//Ordem
				"MDD_LJCLIV",;		   							//Campo
				"C",;				   							//Tipo
				2,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Lj Cliente Vd",;  								//Titulo
				"Lj Cliente Vd",;								//Titulo SPA
				"Lj Cliente Vd",;  								//Titulo ENG
				"Loja Cliente da Venda",;						//Descricao
				"Loja Cliente da Venda",;						//Descricao SPA
				"Loja Cliente da Venda",;						//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_CAIXA"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"18",;					  						//Ordem
				"MDD_CAIXA",;		   							//Campo
				"C",;				   							//Tipo
				3,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Caixa",;		  								//Titulo
				"Caixa",;										//Titulo SPA
				"Caixa",;  										//Titulo ENG
				"Caixa do Recebimento",;						//Descricao
				"Caixa do Recebimento",;						//Descricao SPA
				"Caixa do Recebimento",;						//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_LOJAR"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"19",;					  						//Ordem
				"MDD_LOJAR",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Loja Rcto",;	  								//Titulo
				"Loja Rcto",;									//Titulo SPA
				"Loja Rcto",;									//Titulo ENG
				"Loja do Recebimento",;							//Descricao
				"Loja do Recebimento",;							//Descricao SPA
				"Loja do Recebimento",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"SLJ",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_DOCR"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"20",;					  						//Ordem
				"MDD_DOCR",;		   							//Campo
				"C",;				   							//Tipo
				9,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Doc Rcto",;	  								//Titulo
				"Doc Rcto",;									//Titulo SPA
				"Doc Rcto",;	  								//Titulo ENG
				"Documento de Rcto",;							//Descricao
				"Documento de Rcto",;							//Descricao SPA
				"Documento de Rcto",;							//Descricao ENG
				"@!",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME    
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_ESTR"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"21",;					  						//Ordem
				"MDD_ESTR",;		   							//Campo
				"C",;				   							//Tipo
				3,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Est Rcto",;	  								//Titulo
				"Est Rcto",;									//Titulo SPA
				"Est Rcto",;	  								//Titulo ENG
				"Estacao do Recebimento",;						//Descricao
				"Estacao do Recebimento",;						//Descricao SPA
				"Estacao do Recebimento",;						//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_PDVR"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"22",;					  						//Ordem
				"MDD_PDVR",;		   							//Campo
				"C",;				   							//Tipo
				10,;	  			 							//Tamanho
				0,;					 							//Decimal
				"PDV Rcto",;	  								//Titulo
				"PDV Rcto",;									//Titulo SPA
				"PDV Rcto",;	  								//Titulo ENG
				"PDV do Recebimento",;							//Descricao
				"PDV do Recebimento",;							//Descricao SPA
				"PDV do Recebimento",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_DATAR"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"23",;					  						//Ordem
				"MDD_DATAR",;		   							//Campo
				"D",;				   							//Tipo
				8,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Data Rcto",;	  								//Titulo
				"Data Rcto",;									//Titulo SPA
				"Data Rcto",;	  								//Titulo ENG
				"Data do Recebimento",;							//Descricao
				"Data do Recebimento",;							//Descricao SPA
				"Data do Recebimento",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_HORAR"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"24",;					  						//Ordem
				"MDD_HORAR",;		   							//Campo
				"C",;				   							//Tipo
				5,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Hora Rcto",;	  								//Titulo
				"Hora Rcto",;									//Titulo SPA
				"Hora Rcto",;	  								//Titulo ENG
				"Hora do Rcto",;								//Descricao
				"Hora do Rcto",;								//Descricao SPA
				"Hora do Rcto",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_CLIR"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"25",;					  						//Ordem
				"MDD_CLIR",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Cliente Rcto",;  								//Titulo
				"Cliente Rcto",;								//Titulo SPA
				"Cliente Rcto",;  								//Titulo ENG
				"Cliente do Recebimento",;						//Descricao
				"Cliente do Recebimento",;						//Descricao SPA
				"Cliente do Recebimento",;						//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"SA1",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_LJCLIR"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"26",;					  						//Ordem
				"MDD_LJCLIR",;		   							//Campo
				"C",;				   							//Tipo
				2,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Lj Cliente Rc",;  								//Titulo
				"Lj Cliente Rc",;								//Titulo SPA
				"Lj Cliente Rc",;  								//Titulo ENG
				"Loja Cliente do Recebimento",;					//Descricao
				"Loja Cliente do Recebimento",;					//Descricao SPA
				"Loja Cliente do Recebimento",;					//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_USUINA"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"27",;					  						//Ordem
				"MDD_USUINA",;		   							//Campo
				"C",;				   							//Tipo
				25,;				 							//Tamanho
				0,;					 							//Decimal
				"User Inat",;								//Titulo
				"User Inat",;								//Titulo SPA
				"User Inat",;								//Titulo ENG
				"Usuario Inativacao",;							//Descricao
				"Usuario Inativacao",;							//Descricao SPA
				"Usuario Inativacao",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_SUPINA"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"28",;					  						//Ordem
				"MDD_SUPINA",;		   							//Campo
				"C",;				   							//Tipo
				25,;				 							//Tamanho
				0,;					 							//Decimal
				"Sup Inativ",;								//Titulo
				"Sup Inativ",;								//Titulo SPA
				"Sup Inativ",; 								//Titulo ENG
				"Superior Inativacao",;							//Descricao
				"Superior Inativacao",;							//Descricao SPA
				"Superior Inativacao",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_MOTINA"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"29",;					  						//Ordem
				"MDD_MOTINA",;			   							//Campo
				"M",;				   							//Tipo
				80,;				 							//Tamanho
				0,;					 							//Decimal
				"Motivo Inaiv",;								//Titulo
				"Motivo Inaiv",;								//Titulo SPA
				"Motivo Inaiv",; 								//Titulo ENG
				"Motivo Inativacao",;							//Descricao
				"Motivo Inativacao",;							//Descricao SPA
				"Motivo Inativacao",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoOpc,;						   				//USADO
				"If(Inclui,'',MSMM(MDD->MDD_MEMO1))",;			//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"V",;											//VISUAL
				"V",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_MEMO1"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды	
	aAdd( aSX3,{"MDD",;											//Arquivo
				"30",;					  						//Ordem
				"MDD_MEMO1",;		   							//Campo
				"C",;				   							//Tipo
				6,;					 							//Tamanho
				0,;					 							//Decimal
				"Motivo Inaiv",;								//Titulo
				"Motivo Inaiv",;								//Titulo SPA
				"Motivo Inaiv",; 								//Titulo ENG
				"Motivo Inativacao",;							//Descricao
				"Motivo Inativacao",;							//Descricao SPA
				"Motivo Inativacao",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;											//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf			

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_SERIV"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDD",;											//Arquivo
				"31",;					  						//Ordem
				"MDD_SERIV",;		   							//Campo
				"C",;				   							//Tipo
				3,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Serie Venda",;	  								//Titulo
				"Serie Venda",;									//Titulo SPA
				"Serie Venda",;	  								//Titulo ENG
				"Serie da Venda",;								//Descricao
				"Serie da Venda",;								//Descricao SPA
				"Serie da Venda",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})	
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDD_SERIR"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDD             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды			
	aAdd( aSX3,{"MDD",;											//Arquivo
				"32",;					  						//Ordem
				"MDD_SERIR",;		   							//Campo
				"C",;				   							//Tipo
				3,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Serie Rcto",;	  								//Titulo
				"Serie Rcto",;									//Titulo SPA
				"Serie Rcto",;	  								//Titulo ENG
				"Serie de Rcto",;								//Descricao
				"Serie de Rcto",;								//Descricao SPA
				"Serie de Rcto",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})	
EndIf	

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela SL1 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLT"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLT"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LT_MOEDA"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLT             Ё      
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{	"SLT"		,;												//Arquivo
			cOrdem			,;				  								//Ordem
			"LT_MOEDA"		,;		   										//Campo
			"N"				,;				   								//Tipo
			2				,;					 							//Tamanho
			0				,;					 							//Decimal
			STR0030			,;	//"Moeda"				  					//Titulo
			STR0030			,;	//"Moeda"									//Titulo SPA
			STR0030			,;	//"Moeda"									//Titulo ENG
			STR0030			,;	//"Moeda"									//Descricao
			STR0030			,;	//"Moeda"									//Descricao SPA
			STR0030			,;	//"Moeda"									//Descricao ENG
			"99"			,;												//Picture
			""				,;												//VALID
			"──────────────",;							   					//USADO
			""				,;					  							//RELACAO - default
			""				,;					 							//F3
			1				,;										   		//NIVEL
			cReservNao		,; 				   								//RESERV
			""				,;					 							//CHECK
			""				,;												//TRIGGER
			""				,;					  							//PROPRI
			"N"				,;					 							//BROWSE
			""				,;												//VISUAL
			""				,;				   								//CONTEXT
			""				,;												//OBRIGAT
			""				,;												//VLDUSER
			""				,;												//CBOX
			""				,;												//CBOX SPA
			""				,;												//CBOX ENG
			""				,;												//PICTVAR
			""				,;												//WHEN
			""				,;					  							//INIBRW
			""				,;												//SXG
			""				,;				  								//FOLDER
			"S"				}) 												//PYME
		                                            
Endif		

SX3->(DbSetOrder(1))
SX3->(DbSeek("SB1"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SB1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("B1_IPI"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SB1             Ё      
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{	"SB1"		,;												//Arquivo
			cOrdem			,;				  								//Ordem
			"B1_IPI"		,;		   										//Campo
			"N"				,;				   								//Tipo
			5				,;					 							//Tamanho
			2				,;					 							//Decimal
			STR0030			,;	//"Aliq.IPI"			  					//Titulo
			STR0030			,;	//"Aliq.IPI"								//Titulo SPA
			STR0030			,;	//"Aliq.IPI"								//Titulo ENG
			STR0030			,;	//"Aliq.IPI"								//Descricao
			STR0030			,;	//"Aliq.IPI"								//Descricao SPA
			STR0030			,;	//"Aliq.IPI"								//Descricao ENG
			"@E 99.99" 		,;												//Picture
			""				,;												//VALID
			"─└─═───────────",;							   					//USADO
			""				,;					  							//RELACAO - default
			""				,;					 							//F3
			1				,;										   		//NIVEL
			cReservNao		,; 				   								//RESERV
			""				,;					 							//CHECK
			""				,;												//TRIGGER
			""				,;					  							//PROPRI
			"N"				,;					 							//BROWSE
			""				,;												//VISUAL
			""				,;				   								//CONTEXT
			""				,;												//OBRIGAT
			""				,;												//VLDUSER
			""				,;												//CBOX
			""				,;												//CBOX SPA
			""				,;												//CBOX ENG
			""				,;												//PICTVAR
			""				,;												//WHEN
			""				,;					  							//INIBRW
			""				,;												//SXG
			""				,;				  								//FOLDER
			"S"				})												//PYME
			                                             
Endif		

SX3->(DbSetOrder(1))
SX3->(DbSeek("SBI"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SBI"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("BI_POSIPI"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SBI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SBI",;								   		   		//Arquivo
				cOrdem				,;				  		  		//Ordem
				"BI_POSIPI"			,;		   					 	//Campo
				"C"					,;							   	//Tipo
				10					,;					 			//Tamanho
				0					,;					 			//Decimal
				"Pos.IPI/NCM"		,;								//Titulo
				"Pos.IPI/NCM"		,;	 							//Titulo SPA
				"NCM Pos."			,;	  							//Titulo ENG
				"Nomenclatura Ext.Mercosul",;			 			//Descricao
				"Nomenclatura Ext.Mercosul",;						//Descricao SPA
				"Nomenclatura Ext.Mercosul",;						//Descricao ENG
				"@R 9999.99.99"		,;								//Picture
				"",;											  	//VALID
				"",;				   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				"",;			   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
				"A",;												//VISUAL
				"R",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
EndIf				

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SE1"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SE1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
			
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("E1_DOCTEF"))     
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SE1             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SE1",;											  					//Arquivo
				cOrdem				,;				  						 		//Ordem
				"E1_DOCTEF"	   		,;		   								 		//Campo
				"C"	         		,;				   								//Tipo
				20		 			,;					 							//Tamanho
				0					,;					 							//Decimal
				"Num. NSU"			,;											    //Titulo
				""					,;	 											//Titulo SPA
				""					,;	  											//Titulo ENG
				"Numero NSU-SITEF"	,;										    	//Descricao
				""					,;												//Descricao SPA
				""					,;												//Descricao ENG
				"@!"				,;												//Picture
				""					,;												//VALID
				"──────────────"   	,;				   								//USADO 
				""					,;					  							//RELACAO - default
				""					,;					 							//F3
				1					,;											   	//NIVEL
				"Чю"	            ,;			   									//RESERV 
				""					,;					 							//CHECK
				""					,;												//TRIGGER
				"2"					,;					  							//PROPRI
				""	  				,;					 							//BROWSE
				"V"   				,;												//VISUAL
				""	  				,;				   								//CONTEXT
				""					,;												//OBRIGAT
				""					,;												//VLDUSER
				""					,;												//CBOX
				""					,;				   								//CBOX SPA
				""					,;					  							//CBOX ENG
				""					,;												//PICTVAR
				""					,;												//WHEN
				""					,;					  							//INIBRW
				""					,;												//SXG
				""					,; 							  					//FOLDER
				"S"      			})			
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLQ"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLQ"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LQ_TPORC"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SBI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SLQ",;								   		   		//Arquivo
				cOrdem				,;				  		  		//Ordem
				"LQ_TPORC"			,;		   					 	//Campo
				"C"					,;							   	//Tipo
				1 					,;					 			//Tamanho
				0					,;					 			//Decimal
				"Tipo de Orc"		,;								//Titulo
				"Tipo de Orc"		,;	 							//Titulo SPA
				"Tipo de Orc"   	,;	  							//Titulo ENG
				"Define o tipo do OrГamento",;			 			//Descricao
				"Define o tipo do OrГamento",;						//Descricao SPA
				"Define o tipo do OrГamento",;						//Descricao ENG
				"@!"				,;								//Picture
				"",;											  	//VALID
				"",;				   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				"",;			   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
				"A",;												//VISUAL
				"R",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
EndIf	

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("MDI"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MDI"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDI_FILIAL"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDI",;											//Arquivo
				cOrdem,;					  						//Ordem
				"MDI_FILIAL",;		   							//Campo
				"C",;				   							//Tipo
				2,;					 							//Tamanho
				0,;					 							//Decimal
				"Filial",;		  								//Titulo
				"Filial",;			 							//Titulo SPA
				"Filial",;		  								//Titulo ENG
				"Filial",;										//Descricao
				"Filial",;										//Descricao SPA
				"Filial",;										//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDI_NUMORC"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDI",;											//Arquivo
				cOrdem,;					  						//Ordem
				"MDI_NUMORC",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Orcamento"		,;								//Titulo
				"Orcamento"		,;								//Titulo SPA
				"Orcamento"		,;								//Titulo ENG
				"Num. do Orcamento"	,;							//Descricao
				"Num. do Orcamento"	,;							//Descricao SPA
				"Num. do Orcamento"	,;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW 
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDI_ESTACA"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды					
	aAdd( aSX3,{"MDI",;											//Arquivo
				cOrdem,;					  						//Ordem
				"MDI_ESTACA",;		   							//Campo
				"C",;				   							//Tipo
				3,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Estacao"		,;								//Titulo
				"Estacao"		,;								//Titulo SPA
				"Estacao"		,;								//Titulo ENG
				"Num. da Estacao"	,;							//Descricao
				"Num. da Estacao"	,;							//Descricao SPA
				"Num. da Estacao"	,;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW 
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDI_EMISS"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDI",;											//Arquivo
				cOrdem,;					  						//Ordem
				"MDI_EMISS",;		   							//Campo
				"D",;				   							//Tipo
				8,;					 							//Tamanho
				0,;					 							//Decimal
				"Emissao",;	  									//Titulo
				"Emissao",;		 								//Titulo SPA
				"Emissao",;	  									//Titulo ENG
				"Emissao do Documento",;						//Descricao
				"Emissao do Documento",;						//Descricao SPA
				"Emissao do Documento",;						//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDI_SITUA"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDI",;											//Arquivo
				cOrdem,;					  						//Ordem
				"MDI_SITUA",;		   							//Campo
				"C",;				   							//Tipo
				2,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Situacao",;	  								//Titulo
				"Situacao",;									//Titulo SPA
				"Situacao",;	  								//Titulo ENG
				"SituaГЦo do Registro",;						//Descricao
				"SituaГЦo do Registro",;						//Descricao SPA
				"SituaГЦo do Registro",;						//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDI_STATUS"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDI",;											//Arquivo
				cOrdem,;					  						//Ordem
				"MDI_STATUS",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Status",;	  									//Titulo
				"Status",;										//Titulo SPA
				"Status",;	  									//Titulo ENG
				"Status do Registro",;							//Descricao
				"Status do Registro",;							//Descricao SPA
				"Status do Registro",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("MDJ"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MDJ"
	cOrdem  := SX3->X3_ORDEM
EndIf 

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))

If !SX3->(DbSeek("MDJ_FILIAL"))     
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;					  					//Ordem
				"MDJ_FILIAL",;		   							//Campo
				"C",;				   							//Tipo
				2,;					 							//Tamanho
				0,;					 							//Decimal
				"Filial",;		  								//Titulo
				"Filial",;			 							//Titulo SPA
				"Filial",;		  								//Titulo ENG
				"Filial",;										//Descricao
				"Filial",;										//Descricao SPA
				"Filial",;										//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDJ_DOC"))     
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;					  						//Ordem
				"MDJ_DOC",;			   							//Campo
				"C",;				   							//Tipo
				9,;					 							//Tamanho
				0,;					 							//Decimal
				"N. do Doc.",;	  								//Titulo
				"N. do Doc.",;		 							//Titulo SPA
				"N. do Doc.",;	  								//Titulo ENG
				"Numero do Documento",;							//Descricao
				"Numero do Documento",;							//Descricao SPA
				"Numero do Documento",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

If !SX3->(DbSeek("MDJ_SERIE"))     
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_SERIE",;		   							//Campo
				"C",;				   							//Tipo
				3,;					 							//Tamanho
				0,;					 							//Decimal
				"Serie",;		  								//Titulo
				"Serie",;			 							//Titulo SPA
				"Serie",;		  								//Titulo ENG
				"Serie do Titulo",;								//Descricao
				"Serie do Titulo",;								//Descricao SPA
				"Serie do Titulo",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf


If !SX3->(DbSeek("MDJ_CLIENT"))     
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_CLIENT",;		   							//Campo
				"C",;				   							//Tipo
				6,;					 							//Tamanho
				,;					 							//Decimal
				"Cliente",;		  								//Titulo
				"Cliente",;			 							//Titulo SPA
				"Cliente",;		  								//Titulo ENG
				"Cliente do Titulo",;							//Descricao
				"Cliente do Titulo",;							//Descricao SPA
				"Cliente do Titulo",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf


If !SX3->(DbSeek("MDJ_LOJA"))     
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_LOJA",;		   							//Campo
				"C",;				   							//Tipo
				2,;					 							//Tamanho
				0,;					 							//Decimal
				"Loja",;		  								//Titulo
				"Loja",;			 							//Titulo SPA
				"Loja",;		  								//Titulo ENG
				"Loja do Cliente",;								//Descricao
				"Loja do Cliente",;								//Descricao SPA
				"Loja do Cliente",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf



If !SX3->(DbSeek("MDJ_OPER"))     
	cOrdem  := Soma1(cOrdem)		
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_OPER",;		   							//Campo
				"C",;				   							//Tipo
				1,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Tipo de Operacao"		,;						//Titulo
				"Tipo de Operacao"		,;						//Titulo SPA
				"Tipo de Operacao"		,;						//Titulo ENG
				"B - Baixa E - Estorno"	,;						//Descricao
				"B - Baixa E - Estorno"	,;						//Descricao SPA
				"B - Baixa E - Estorno"	,;						//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDJ_EMIS"))     
	cOrdem  := Soma1(cOrdem)                                     
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_EMIS",;		   							//Campo
				"D",;				   							//Tipo
				8,;					 							//Tamanho
				0,;					 							//Decimal
				"Emissao",;	  									//Titulo
				"Emissao",;		 								//Titulo SPA
				"Emissao",;	  									//Titulo ENG
				"Data da Emissao",;								//Descricao
				"Data da Emissao",;								//Descricao SPA
				"Data da Emissao",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDJ_NCCUSA"))     
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_NCCUSA",;		   							//Campo
				"N",;				   							//Tipo
				15,;					 							//Tamanho
				2,;					 							//Decimal
				"NCC Usada",;	  								//Titulo
				"NCC Usada",;		 							//Titulo SPA
				"NCC Usada",;	  								//Titulo ENG
				"NCC Usada na Venda",;							//Descricao
				"NCC Usada na Venda",;							//Descricao SPA
				"NCC Usada na Venda",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDJ_NCCGER"))     
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_NCCGER",;		   							//Campo
				"N",;				   							//Tipo
				15,;  				 							//Tamanho
				2,;					 							//Decimal
				"NCC Gerada",;	  								//Titulo
				"NCC Gerada",;		 							//Titulo SPA
				"NCC Gerada",;	  								//Titulo ENG
				"NCC Gerada na Venda",;							//Descricao
				"NCC Gerada na Venda",;							//Descricao SPA
				"NCC Gerada na Venda",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDJ_NUMORC"))     
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_NUMORC",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Orcamento"		,;								//Titulo
				"Orcamento"		,;								//Titulo SPA
				"Orcamento"		,;								//Titulo ENG
				"Num. do Orcamento"	,;							//Descricao
				"Num. do Orcamento"	,;							//Descricao SPA
				"Num. do Orcamento"	,;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW 
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

If !SX3->(DbSeek("MDJ_OPERAD"))     
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_OPERAD",;		   							//Campo
				"C",;				   							//Tipo
				3,;					 							//Tamanho
				0,;					 							//Decimal
				"Operador",;		  							//Titulo
				"Operador",;			 						//Titulo SPA
				"Operador",;		  							//Titulo ENG
				"Nome do Operador",;							//Descricao
				"Nome do Operador",;							//Descricao SPA
				"Nome do Operador",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDJ_SITUA"))     
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_SITUA",;		   							//Campo
				"C",;				   							//Tipo
				2,;	  				 							//Tamanho
				0,;					 							//Decimal
				"Situacao",;	  								//Titulo
				"Situacao",;									//Titulo SPA
				"Situacao",;	  								//Titulo ENG
				"OK, NP-Nao Processado e ER-Falha",;			//Descricao
				"OK, NP-Nao Processado e ER-Falha",;			//Descricao SPA
				"OK, NP-Nao Processado e ER-Falha",;			//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDJ_CREDIT"))
     cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_CREDIT",;		   							//Campo
				"N",;				   							//Tipo
				18,;  				 							//Tamanho
				2,;					 							//Decimal
				"Credito",;	  									//Titulo
				"Credito",;		 								//Titulo SPA
				"Credito",;	  				  					//Titulo ENG
				"Credito utilizado na Venda",;					//Descricao
				"Credito utilizado na Venda",;					//Descricao SPA
				"Credito utilizado na Venda",;					//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDJ_DTVAL"))
     cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDJ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDJ_DTVAL",;		   							//Campo
				"D",;				   							//Tipo
				8,;					 							//Tamanho
				0,;					 							//Decimal
				"Data de Vali",;	  									//Titulo
				"Data de Vali",;		 								//Titulo SPA
				"Data de Vali",;	  									//Titulo ENG
				"Data de validade da NCC",;								//Descricao
				"Data de validade da NCC",;								//Descricao SPA
				"Data de validade da NCC",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf


//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("MDK"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MDK"
	cOrdem  := SX3->X3_ORDEM
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDK_FILIAL"))     
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_FILIAL",;		   							//Campo
				"C",;				   							//Tipo
				2,;					 							//Tamanho
				0,;					 							//Decimal
				"Filial",;		  								//Titulo
				"Filial",;			 							//Titulo SPA
				"Filial",;		  								//Titulo ENG
				"Filial",;										//Descricao
				"Filial",;										//Descricao SPA
				"Filial",;										//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_DOC"))     
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_DOC",;			   							//Campo
				"C",;				   							//Tipo
				9,;					 							//Tamanho
				0,;					 							//Decimal
				"N. do Doc.",;	  								//Titulo
				"N. do Doc.",;		 							//Titulo SPA
				"N. do Doc.",;	  								//Titulo ENG
				"Numero do Documento",;							//Descricao
				"Numero do Documento",;							//Descricao SPA
				"Numero do Documento",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

If !SX3->(DbSeek("MDK_SERIE"))     
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_SERIE",;		   							//Campo
				"C",;				   							//Tipo
				3,;					 							//Tamanho
				0,;					 							//Decimal
				"Serie",;		  								//Titulo
				"Serie",;			 							//Titulo SPA
				"Serie",;		  								//Titulo ENG
				"Serie do Titulo",;								//Descricao
				"Serie do Titulo",;								//Descricao SPA
				"Serie do Titulo",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

If !SX3->(DbSeek("MDK_CLIENT"))     
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_CLIENT",;		   							//Campo
				"C",;				   							//Tipo
				6,;					 							//Tamanho
				,;					 							//Decimal
				"Cliente",;		  								//Titulo
				"Cliente",;			 							//Titulo SPA
				"Cliente",;		  								//Titulo ENG
				"Cliente do Titulo",;							//Descricao
				"Cliente do Titulo",;							//Descricao SPA
				"Cliente do Titulo",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_LOJA"))     
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_LOJA",;		   							//Campo
				"C",;				   							//Tipo
				2,;					 							//Tamanho
				0,;					 							//Decimal
				"Loja",;		  								//Titulo
				"Loja",;			 							//Titulo SPA
				"Loja",;		  								//Titulo ENG
				"Loja do Cliente",;								//Descricao
				"Loja do Cliente",;								//Descricao SPA
				"Loja do Cliente",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_SALDO"))     
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_SALDO",;		   							//Campo
				"N",;				   							//Tipo
				18,;				 							//Tamanho
				2,;					 							//Decimal
				"Saldo",;		  								//Titulo
				"Saldo",;			 							//Titulo SPA
				"Saldo",;		  								//Titulo ENG
				"Saldo do titulo",;								//Descricao
				"Saldo do titulo",;								//Descricao SPA
				"Saldo do titulo",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_TITULO"))     
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_TITULO",;			   						//Campo
				"C",;				   							//Tipo
				9,;					 							//Tamanho
				0,;					 							//Decimal
				"N. do Titulo",;	  							//Titulo
				"N. do Titulo",;		 						//Titulo SPA
				"N. do Titulo",;	  							//Titulo ENG
				"Numero do Titulo",;							//Descricao
				"Numero do Titulo",;							//Descricao SPA
				"Numero do Titulo",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_DTNCC"))     
	cOrdem  := Soma1(cOrdem)

	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,; 				  						//Ordem
				"MDK_DTNCC",;			   						//Campo
				"D",;				   							//Tipo
				8,;					 							//Tamanho
				0,;					 							//Decimal
				"Emissao",;	  									//Titulo
				"Emissao",;		 								//Titulo SPA
				"Emissao",;	  									//Titulo ENG
				"Emissao do Titulo",;							//Descricao
				"Emissao do Titulo",;							//Descricao SPA
				"Emissao do Titulo",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

If !SX3->(DbSeek("MDK_NUMREC"))     
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_NUMREC",;			   						//Campo
				"N",;				   							//Tipo
				18,;				 							//Tamanho
				0,;					 							//Decimal
				"Num Recno",;	  								//Titulo
				"Num Recno",;		 							//Titulo SPA
				"Num Recno",;	  								//Titulo ENG
				"Recno do Titulo",;								//Descricao
				"Recno do Titulo",;								//Descricao SPA
				"Recno do Titulo",;								//Descricao ENG
				"",;											//Picture
				"",;   											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_SALDO2"))     
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_SALDO2",;		   							//Campo
				"N",;				   							//Tipo
				18,;				 							//Tamanho
				2,;					 							//Decimal
				"Saldo 2",;		  								//Titulo
				"Saldo 2",;			 							//Titulo SPA
				"Saldo 2",;		  								//Titulo ENG
				"Saldo 2 do titulo",;								//Descricao
				"Saldo 2 do titulo",;								//Descricao SPA
				"Saldo 2 do titulo",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf			  

If !SX3->(DbSeek("MDK_MVMOED"))     
	cOrdem  := Soma1(cOrdem)			  
	
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_MVMOED",;		   							//Campo
				"C",;				   							//Tipo
				15,;				 							//Tamanho
				0,;					 							//Decimal
				"Moeda 1",;		  								//Titulo
				"Moeda 1",;			 							//Titulo SPA
				"Moeda 1",;		  								//Titulo ENG
				"Titulo da moeda 1",;							//Descricao
				"Titulo da moeda 1",;							//Descricao SPA
				"Titulo da moeda 1",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_MOEDA"))     
	cOrdem  := Soma1(cOrdem)		    

	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_MOEDA",;		   							//Campo
				"N",;				   							//Tipo
				2,;					 							//Tamanho
				0,;					 							//Decimal
				"Moeda",;		  								//Titulo
				"Moeda",;			 							//Titulo SPA
				"Moeda",;		  								//Titulo ENG
				"Moeda do Titulo",;								//Descricao
				"Moeda do Titulo",;								//Descricao SPA
				"Moeda do Titulo",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_PREFIX"))     
	cOrdem  := Soma1(cOrdem)
			    
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_PREFIX",;		   							//Campo
				"C",;				   							//Tipo
				3,;					 							//Tamanho
				0,;					 							//Decimal
				"Prefixo",;		  								//Titulo
				"Prefixo",;			 							//Titulo SPA
				"Prefixo",;		  								//Titulo ENG
				"Prefixo do titulo",;							//Descricao
				"Prefixo do titulo",;							//Descricao SPA
				"Prefixo do titulo",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_PARCEL"))     
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_PARCEL",;		   							//Campo
				"C",;				   							//Tipo
				3,;					 							//Tamanho
				0,;					 							//Decimal
				"Parcela",;		  								//Titulo
				"Parcela",;			 							//Titulo SPA
				"Parcela",;		  								//Titulo ENG
				"Parcela do Titulo",;							//Descricao
				"Parcela do Titulo",;							//Descricao SPA
				"Parcela do Titulo",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf			       

If !SX3->(DbSeek("MDK_TIPO"))     
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_TIPO",;		   							//Campo
				"C",;				   							//Tipo
				3,;					 							//Tamanho
				0,;					 							//Decimal
				"Tipo",;		  								//Titulo
				"Tipo",;			 							//Titulo SPA
				"Tipo",;		  								//Titulo ENG
				"Tipo do titulo",;								//Descricao
				"Tipo do titulo",;								//Descricao SPA
				"Tipo do titulo",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_NUMORC"))
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3, { ;
				'MDK'																		, ; //X3_ARQUIVO
				cOrdem																		, ; //X3_ORDEM
				'MDK_NUMORC'																, ; //X3_CAMPO
				'C'																			, ; //X3_TIPO
				6																			, ; //X3_TAMANHO
				0																			, ; //X3_DECIMAL
				"Orcamento"																	, ; //X3_TITULO 	// "OrГamento"
				"Orcamento"																	, ; //X3_TITSPA
				"Orcamento"																	, ; //X3_TITENG
				"Num. do Orcamento"															, ; //X3_DESCRIC 	//"Num. do OrГamento"
				"Num. do Orcamento"															, ; //X3_DESCSPA
				"Num. do Orcamento"															, ; //X3_DESCENG
				'999999'																	, ; //X3_PICTURE
				''																			, ; //X3_VALID
				cUsadoNao																	, ; //X3_USADO
				''																			, ; //X3_RELACAO
				''																			, ; //X3_F3
				1																			, ; //X3_NIVEL
				cReservNao																	, ; //X3_RESERV
				''																			, ; //X3_CHECK
				''																			, ; //X3_TRIGGER
				'S'																			, ; //X3_PROPRI
				'S'																			, ; //X3_BROWSE
				'V'																			, ; //X3_VISUAL
				'R'																			, ; //X3_CONTEXT
				''																			, ; //X3_OBRIGAT
				''																			, ; //X3_VLDUSER
				''																			, ; //X3_CBOX
				''																			, ; //X3_CBOXSPA
				''																			, ; //X3_CBOXENG
				''																			, ; //X3_PICTVAR
				''																			, ; //X3_WHEN
				''																			, ; //X3_INIBRW
				''																   			, ; //X3_GRPSXG
				''																			, ; //X3_FOLDER
				'N'																			} ) //X3_PYME
EndIf

If !SX3->(DbSeek("MDK_NSUTEF"))
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_NSUTEF",;		   							//Campo
				"C",;				   							//Tipo
				9,;					 							//Tamanho
				0,;					 							//Decimal
				"Num NSU",;		  							//Titulo
				"Num NSU",;			 						//Titulo SPA
				"Num NSU",;		  							//Titulo ENG
				"Numero NSU Sitef",;								//Descricao
				"Numero NSU Sitef",;								//Descricao SPA
				"Numero NSU Sitef",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_DOCTEF"))
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_DOCTEF",;		   							//Campo
				"C",;				   							//Tipo
				20,;					 							//Tamanho
				0,;					 							//Decimal
				"Doc Sitef",;		  							//Titulo
				"Doc Sitef",;			 						//Titulo SPA
				"Doc Sitef",;		  							//Titulo ENG
				"Documento Sitef",;								//Descricao
				"Documento Sitef",;								//Descricao SPA
				"Documento Sitef",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_NATUREZ"))
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_NATUREZ",;		   							//Campo
				"C",;				   							//Tipo
				10,;					 							//Tamanho
				0,;					 							//Decimal
				"Natureza",;		  							//Titulo
				"Natureza",;			 						//Titulo SPA
				"Natureza",;		  							//Titulo ENG
				"Codigo da natureza",;								//Descricao
				"Codigo da natureza",;								//Descricao SPA
				"Codigo da natureza",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_BCOCHQ"))
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_BCOCHQ",;		   							//Campo
				"C",;				   							//Tipo
				10,;					 							//Tamanho
				0,;					 							//Decimal
				"Bco. Cheque",;		  							//Titulo
				"Bco. Cheque",;			 						//Titulo SPA
				"Bco. Cheque",;		  							//Titulo ENG
				"Banco Cheque Liquidacao",;								//Descricao
				"Banco Cheque Liquidacao",;								//Descricao SPA
				"Banco Cheque Liquidacao",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_AGECHQ"))
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_AGECHQ",;		   							//Campo
				"C",;				   							//Tipo
				5,;					 							//Tamanho
				0,;					 							//Decimal
				"Ag. Cheque",;		  							//Titulo
				"Ag. Cheque",;			 						//Titulo SPA
				"Ag. Cheque",;		  							//Titulo ENG
				"Agencia Cheque Liquidacao",;								//Descricao
				"Agencia Cheque Liquidacao",;								//Descricao SPA
				"Agencia Cheque Liquidacao",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

If !SX3->(DbSeek("MDK_CTACHQ"))
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"MDK",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDK_CTACHQ",;		   							//Campo
				"C",;				   							//Tipo
				10,;					 							//Tamanho
				0,;					 							//Decimal
				"Cta. Cheque",;		  							//Titulo
				"Cta. Cheque",;			 						//Titulo SPA
				"Cta. Cheque",;		  							//Titulo ENG
				"Conta Cheque Liquidacao",;								//Descricao
				"Conta Cheque Liquidacao",;								//Descricao SPA
				"Conta Cheque Liquidacao",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf


//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLG"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SLG"
	cOrdem  := SX3->X3_ORDEM
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LG_SERPDV"))
     cOrdem  := Soma1(cOrdem)
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLG             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{	'SLG',;
				cOrdem,;
				'LG_SERPDV',;
				'C',;
				20,;
				0,;
				'Serie PDV',;
				'Serie PDV',;
				'Serie PDV',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'───────────────',;
				'',;
				'',;
				0,;
				'Чю',;
				'',;
				'',;
				'U',;
				'N',;
				'A',;
				'R',;
				' ',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})  
EndIf			

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLX"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SLX"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf
			
Aadd(aSX3,{	'SLX',;
			cOrdem,;
			'LX_ALIQICM',;
			'N',;
			5,;
			2,;
			'Aliquota ICMS',;
			'Aliquota ICMS',;
			'Aliquota ICMS',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'──────────────═',;
			'',;
			'',;
			0,;
			'Чю',;
			'',;
			'',;
			'U',;
			'N',;
			'A',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
		
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "B1_VACINA" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SB1             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	
	aAdd( aSX3,{"SB1",;											//Arquivo
				cOrdem,;				  						//Ordem
				"B1_VACINA",;		   							//Campo
				"C",;				   							//Tipo
				1,;					 							//Tamanho
				0,;					 							//Decimal
				"Vacina ?",;							    	//Titulo
				"Vacina ?",;							    	//Titulo SPA
				"Vacina ?",; 						    		//Titulo ENG
				"Produto И Vacina ?",;			        		//Descricao
				"Produto И Vacina ?",;				        	//Descricao SPA
				"Produto И Vacina ?",;			        		//Descricao ENG
				"",;											//Picture
				"Pertence('12')",;								//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"1=Sim;2=NЦo",;			   						//CBOX
				"1=Sim;2=NЦo",;									//CBOX SPA
				"1=Sim;2=NЦo",;									//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("MDL"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MDL"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDL_FILIAL"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDL             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDL",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDL_FILIAL",;		   							//Campo
				"C",;				   							//Tipo
				2,;					 							//Tamanho
				0,;					 							//Decimal
				STR0039,;		  								//Titulo //"Filial"
				STR0039,;			 							//Titulo SPA //"Filial"
				STR0039,;		  								//Titulo ENG //"Filial"
				STR0039,;										//Descricao //"Filial"
				STR0039,;										//Descricao SPA //"Filial"
				STR0039,;										//Descricao ENG //"Filial"
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservNao,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf


//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDL_NFCUP"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDL             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDL",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDL_NFCUP",;		   							//Campo
				"C",;				   							//Tipo
				9,;	  				 							//Tamanho
				0,;					 							//Decimal
				STR0040,;	  								//Titulo //"NF Venda"
				STR0040,;									//Titulo SPA //"NF Venda"
				STR0040,;	  								//Titulo ENG //"NF Venda"
				STR0041 ,;							//Descricao //"Nota Fiscal s/ CF"
				STR0041,;							//Descricao SPA //"Nota Fiscal s/ CF"
				STR0041,;							//Descricao ENG //"Nota Fiscal s/ CF"
				"@!",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDL_SERIE"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDL             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDL",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDL_SERIE",;		   							//Campo
				"C",;				   							//Tipo
				3,;	  				 							//Tamanho
				0,;					 							//Decimal
				STR0042 ,;	  								//Titulo //"Serie NF"
				STR0042 ,;									//Titulo SPA //"Serie NF"
				STR0042 ,;	  								//Titulo ENG //"Serie NF"
				STR0043 ,;							//Descricao //"Serie da NF CF  "
				STR0043 ,;							//Descricao SPA //"Serie da NF CF  "
				STR0043 ,;							//Descricao ENG //"Serie da NF CF  "
				"@!",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDL_CUPOM"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDL             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDL",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDL_CUPOM",;		   							//Campo
				"C",;				   							//Tipo
				9,;	  				 							//Tamanho
				0,;					 							//Decimal
				STR0040,;	  								//Titulo //"NF Venda"
				STR0040,;									//Titulo SPA //"NF Venda"
				STR0040,;	  								//Titulo ENG //"NF Venda"
				STR0041 ,;							//Descricao //"Nota Fiscal s/ CF"
				STR0041,;							//Descricao SPA //"Nota Fiscal s/ CF"
				STR0041,;							//Descricao ENG //"Nota Fiscal s/ CF"
				"@!",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDL_SERCUP"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDL             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDL",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDL_SERCUP",;		   							//Campo
				"C",;				   							//Tipo
				3,;	  				 							//Tamanho
				0,;					 							//Decimal
				STR0042 ,;	  								//Titulo //"Serie NF"
				STR0042 ,;									//Titulo SPA //"Serie NF"
				STR0042 ,;	  								//Titulo ENG //"Serie NF"
				STR0043 ,;							//Descricao //"Serie da NF CF  "
				STR0043 ,;							//Descricao SPA //"Serie da NF CF  "
				STR0043 ,;							//Descricao ENG //"Serie da NF CF  "
				"@!",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDL_F2RECN"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDL             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"MDL",;											//Arquivo
				cOrdem,;				  						//Ordem
				"MDL_F2RECN",;		   							//Campo
				"N",;	 			   							//Tipo
				11,;	  			 							//Tamanho
				0,;					 							//Decimal
				STR0044 ,;	  								//Titulo //"Recno F2"
				STR0044 ,;									//Titulo SPA //"Recno F2"
				STR0044 ,;	  								//Titulo ENG //"Recno F2"
				STR0045 ,;							//Descricao //"Recno do SF2  "
				STR0045 ,;							//Descricao SPA //"Recno do SF2  "
				STR0045 ,;							//Descricao ENG //"Recno do SF2  "
				"",;											//Picture
				"",;											//VALID
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"V",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;					   						//CBOX
				"",;											//CBOX SPA
				"",;											//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLZ"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLZ"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LZ_COD"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLZ             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"SLZ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"LZ_COD",;		   								//Campo
				"C",;				   							//Tipo
				2,;				 								//Tamanho
				0,;					 							//Decimal
				"Codigo",;	  									//Titulo
				"Codigo",;		 								//Titulo SPA
				"Codigo",;	  									//Titulo ENG
				"Codigo da PBM",;								//Descricao
				"Codigo da PBM",;								//Descricao SPA
				"Codigo da PBM",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoObr,;							   			//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservObr,;				   					//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;									   		//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf


//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LZ_COD"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLZ             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"SLZ",;											//Arquivo
				cOrdem,;				  						//Ordem
				"LZ_DESC",;		   								//Campo
				"C",;				   							//Tipo
				50,;				 							//Tamanho
				0,;					 							//Decimal
				"Descricao",;		  							//Titulo
				"Descricao",;			 						//Titulo SPA
				"Descricao",;		  							//Titulo ENG
				"Descricao da PBM",;							//Descricao
				"Descricao da PBM",;							//Descricao SPA
				"Descricao da PBM",;							//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservObr,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf	

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LZ_FUNCAO"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLZ             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	aAdd( aSX3,{"SLZ",;											//Arquivo
				cOrdem,;					  						//Ordem
				"LZ_FUNCAO",;		   							//Campo
				"C",;				   							//Tipo
				50,;					 						//Tamanho
				0,;					 							//Decimal
				"Funcao",;		  								//Titulo
				"Funcao",;			 							//Titulo SPA
				"Funcao",;		  								//Titulo ENG
				"Funcao da PBM",;								//Descricao
				"Funcao da PBM",;								//Descricao SPA
				"Funcao da PBM",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoObr,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservObr,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"S",;					 						//BROWSE
				"",;											//VISUAL
				"",;				   							//CONTEXT
				"",;											//OBRIGAT
				"",;											//VLDUSER
				"",;											//CBOX
				"",;				   							//CBOX SPA
				"",;					  						//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;					  						//INIBRW
				"",;											//SXG
				"",;				  							//FOLDER
				"S"})											//PYME
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("MDM"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "MDM"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf				
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDM_FILIAL"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDM             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDM",;				//Arquivo
		cOrdem,;						//Ordem
		"MDM_FILIAL",;				//Campo
		"C",;						//Tipo
		2,;							//Tamanho
		0,;							//Decimal
		"Filial",;			//Titulo
		"Filial",;			//Titulo SPA
		"Filial",;			//Titulo ENG
		"Filial",;		//Descricao
		"Filial",;				//Descricao SPA
		"Filial",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		cUsadoObr,;					//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"──",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"─",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDM_BXFILI"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDM             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDM",;				//Arquivo
		cOrdem,;						//Ordem
		"MDM_BXFILI",;				//Campo
		"C",;						//Tipo
		2,;							//Tamanho
		0,;							//Decimal
		"Filial BX      ",;			//Titulo
		"Filial BX    ",;			//Titulo SPA
		"Filial BX      ",;			//Titulo ENG
		"Filial do Titulo Baixado",;		//Descricao
		"Filial do Titulo Baixado",;				//Descricao SPA
		"Filial do Titulo Baixado",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		cUsadoObr,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"──",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"─",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDM_PREFIX"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDM             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDM",;				//Arquivo
		cOrdem,;						//Ordem
		"MDM_PREFIX",;				//Campo
		"C",;						//Tipo
		3,;							//Tamanho
		0,;							//Decimal
		"Prefixo",;			//Titulo
		"Prefixo",;			//Titulo SPA
		"Prefixo",;			//Titulo ENG
		"Prefixo do Titulo Baixado",; 	//Descricao
		"Prefixo do Titulo Baixado",;	//Descricao SPA
		"Prefixo do Titulo Baixado",;	//Descricao ENG
		"@!",;			   			//Picture
		"",;						//VALID
		cUsadoObr,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"ЧA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"─",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;			  			//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDM_NUM"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDM             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDM",;				//Arquivo
		cOrdem,;					//Ordem
		"MDM_NUM",;					//Campo
		"C",;						//Tipo
		nTamE1Num,;					//Tamanho
		0,;							//Decimal
		"Numero",;					//Titulo
		"Numero",;					//Titulo SPA
		"Numero",;					//Titulo ENG
		"Numero do Titulo Baixado",;//Descricao
		"Numero do Titulo Baixado",;//Descricao SPA
		"Numero do Titulo Baixado",;//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		cUsadoObr,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"ЧA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"─",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDM_PARCEL"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDM             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDM",;				//Arquivo
		cOrdem,;					//Ordem
		"MDM_PARCEL",;				//Campo
		"C",;						//Tipo
		3,;							//Tamanho
		0,;							//Decimal
		"Parcela",;					//Titulo
		"Parcela",;					//Titulo SPA
		"Parcela",;					//Titulo ENG
		"Parcela do Titulo Baixado.",;		//Descricao
		"Parcela do Titulo Baixado.",;		//Descricao SPA
		"Parcela do Titulo Baixado.",;		//Descricao ENG
		"",;						//Picture
		"",;		  				//VALID
		cUsadoObr,;			//USADO
		"'2'",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"├ю",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD  
		
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDM_TIPO"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDM             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDM",;				//Arquivo
		cOrdem,;					//Ordem
		"MDM_TIPO",;				//Campo
		"C",;						//Tipo
		3,;							//Tamanho
		0,;							//Decimal
		"Tipo",;					//Titulo
		"Tipo",;					//Titulo SPA
		"Tipo",;					//Titulo ENG
		"Tipo do Titulo Baixado.",;		//Descricao
		"Tipo do Titulo Baixado.",;		//Descricao SPA
		"Tipo do Titulo Baixado.",;		//Descricao ENG
		"!@",;				//Picture
		"",;		  				//VALID
		cUsadoObr,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"├ю",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDM_SEQ"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDM             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDM",;				//Arquivo
		cOrdem,;					//Ordem
		"MDM_SEQ",;			     	//Campo
		"C",;						//Tipo
		2,;							//Tamanho
		0,;							//Decimal
		"Sequencia",;			   		//Titulo
		"Sequencia",;			  		//Titulo SPA
		"Sequencia",;		  			//Titulo ENG
		"Sequencia de baixa do Titulo",;	   		//Descricao
		"Sequencia de baixa do Titulo",;	  		//Descricao SPA
		"Sequencia de baixa do Titulo",;	 		//Descricao ENG
		"@!",;			  			//Picture
		"",;		  				//VALID
		cUsadoObr,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"├ю",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf   

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDM_DATA"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDM             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDM",;				//Arquivo
		cOrdem,;					//Ordem
		"MDM_DATA",;		     	//Campo
		"D",;						//Tipo
		8,;							//Tamanho
		0,;							//Decimal
		"Data",;		   		//Titulo
		"Data",;		  		//Titulo SPA
		"Data",;		  		//Titulo ENG
		"Data da Baixa",;	   		//Descricao
		"Data da Baixa",;	  		//Descricao SPA
		"Data da Baixa",;	 		//Descricao ENG
		"@!",;			  			//Picture
		"",;		  				//VALID
		cUsadoObr,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"├ю",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf   

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDM_LOTE"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDM             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDM",;				//Arquivo
		cOrdem,;					//Ordem
		"MDM_LOTE",;		     	//Campo
		"C",;						//Tipo
		9,;							//Tamanho
		0,;							//Decimal
		"Lote",;		   			//Titulo
		"Lote",;		   			//Titulo SPA
		"Lote",;		  			//Titulo ENG
		"Lote de Baixas",;	   		//Descricao
		"Lote de Baixas",;	  		//Descricao SPA
		"Lote de Baixas",;	 		//Descricao ENG
		"@!",;			  			//Picture
		"",;		  				//VALID
		cUsadoObr,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"├ю",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf   


//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("MDM_ESTORN"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDM             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDM",;				//Arquivo
		cOrdem,;					//Ordem
		"MDM_ESTORN",;		     	//Campo
		"C",;						//Tipo
		1,;							//Tamanho
		0,;							//Decimal
		"Estorno",;		 	  		//Titulo
		"Estorno",;		  			//Titulo SPA
		"Estorno",;		  			//Titulo ENG
		"Estorno da Baixa 1=SIM 2=NAO",;	   		//Descricao
		"Estorno da Baixa 1=SIM 2=NAO",;	  		//Descricao SPA
		"Estorno da Baixa 1=SIM 2=NAO",;	 		//Descricao ENG
		"@!",;			  			//Picture
		"",;		  				//VALID
		cUsadoObr,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"├ю",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf   

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("MDN"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "MDN"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf				
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
DbSetOrder(2)
If !SX3->(DbSeek("MDN_FILIAL"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDN             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDN",;				//Arquivo
				cOrdem,;					//Ordem
				"MDN_FILIAL",;				//Campo
				"C",;						//Tipo
				2,;							//Tamanho
				0,;							//Decimal
				"Filial"				,;	//Titulo
				"Filial"				,;	//Titulo SPA
				"Filial"				,; //Titulo ENG
				"Filial",;		//Descricao
				"Filial do Titulo",;				//Descricao SPA
				"Filial do Titulo",;	//Descricao ENG
				"@!",;						//Picture
				"",;						//VALID
				cUsadoObr,;			//USADO
				"",;						//RELACAO
				"",;						//F3
				0,;							//NIVEL
				"──",;						//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"",;						//BROWSE
				"",;						//VISUAL
				"R",;						//CONTEXT
				"─",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"S",;						//PYME
				"N",;						//IDXSRV
				"N",;						//ORTOGRA
				"N"})						//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
DbSetOrder(2)
If !SX3->(DbSeek("MDN_GRFILI"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDN             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDN",;						//Arquivo
				cOrdem,;					//Ordem
				"MDN_GRFILI",;				//Campo
				"C",;						//Tipo
				2,;		   					//Tamanho
				0,;							//Decimal
				"Filial GR",;				//Titulo
				"Filial GR",;				//Titulo SPA
				"Filial GR",;				//Titulo ENG
				"Filial Titulo Gerado",; 	//Descricao
				"Filial Titulo Gerado",;	//Descricao SPA
				"Filial Titulo Gerado",;	//Descricao ENG
				"@!",;			   			//Picture
				"",;						//VALID
				cUsadoObr,;			//USADO
				"",;						//RELACAO
				"",;						//F3
				0,;							//NIVEL
				"ЧA",;						//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"S",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"─",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;			  			//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"S",;						//PYME
				"N",;						//IDXSRV
				"N",;						//ORTOGRA
				"N"})						//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
DbSetOrder(2)
If !SX3->(DbSeek("MDN_PREFIX"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDN             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDN",;					//Arquivo
				cOrdem,;					//Ordem
				"MDN_PREFIX",;				//Campo
				"C",;						//Tipo
				3,;							//Tamanho
				0,;							//Decimal
				"Prefixo",;			//Titulo
				"Prefixo",;			//Titulo SPA
				"Prefixo",;			//Titulo ENG
				"Prefixo do Titulo",;//Descricao
				"Prefixo do Titulo",;//Descricao SPA
				"Prefixo do Titulo",;//Descricao ENG
				"@!",;						//Picture
				"",;						//VALID
				cUsadoObr,;			//USADO
				"",;						//RELACAO
				"",;						//F3
				0,;							//NIVEL
				"ЧA",;						//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"S",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"─",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"S",;						//PYME
				"N",;						//IDXSRV
				"N",;						//ORTOGRA
				"N"})						//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
DbSetOrder(2)
If !SX3->(DbSeek("MDN_NUM"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDN             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDN",;						//Arquivo
				cOrdem,;					//Ordem
				"MDN_NUM",;					//Campo
				"C",;						//Tipo
				nTamE1Num,;					//Tamanho
				0,;							//Decimal
				"Numero",;				//Titulo
				"Numero",;				//Titulo SPA
				"Numero",;				//Titulo ENG
				"Numero do Titulo",;		//Descricao
				"Numero do Titulo",;		//Descricao SPA
				"Numero do Titulo",;		//Descricao ENG
				"@!",;						//Picture
				"",;		  				//VALID
				cUsadoObr,;			//USADO
				"'2'",;						//RELACAO
				"",;						//F3
				0,;							//NIVEL
				"├ю",;						//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"S",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;			   			//CBOX
				"",;			  			//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"S",;						//PYME
				"N",;						//IDXSRV
				"N",;						//ORTOGRA
				"N"})						//IDXFLD  
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
DbSetOrder(2)
If !SX3->(DbSeek("MDN_PARCEL"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDN             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDN",;		 				//Arquivo
				cOrdem,;					//Ordem
				"MDN_PARCEL",;				//Campo
				"C",;						//Tipo
				3,;							//Tamanho
				0,;							//Decimal
				"Parcela",;					//Titulo
				"Parcela",;					//Titulo SPA
				"Parcela",;					//Titulo ENG
				"Parcela do Titulo",;		//Descricao
				"Parcela do Titulo",;		//Descricao SPA
				"Parcela do Titulo",;		//Descricao ENG
				"",;				//Picture
				"",;		  				//VALID
				cUsadoObr,;			//USADO
				"",;						//RELACAO
				"",;						//F3
				0,;							//NIVEL
				"├ю",;						//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"S",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;			   			//CBOX
				"",;			  			//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"S",;						//PYME
				"N",;						//IDXSRV
				"N",;						//ORTOGRA
				"N"})						//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
DbSetOrder(2)
If !SX3->(DbSeek("MDN_TIPO"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDN             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDN",;				//Arquivo
		cOrdem,;					//Ordem
		"MDN_TIPO",;				//Campo
		"C",;						//Tipo
		3,;							//Tamanho
		0,;							//Decimal
		"Tipo",;					//Titulo
		"Tipo",;					//Titulo SPA
		"Tipo",;					//Titulo ENG
		"Tipo do Titulo",;		//Descricao
		"Tipo do Titulo",;		//Descricao SPA
		"Tipo do Titulo",;		//Descricao ENG
		"!@",;				//Picture
		"",;		  				//VALID
		cUsadoObr,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"├ю",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;			   			//CBOX
		"",;			  			//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
DbSetOrder(2)
If !SX3->(DbSeek("MDN_LOTE"))
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela MDN             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"MDN",;				//Arquivo
				cOrdem,;					//Ordem
				"MDN_LOTE",;				//Campo
				"C",;						//Tipo
				9,;							//Tamanho
				0,;							//Decimal
				"Lote",;					//Titulo
				"Lote",;					//Titulo SPA
				"Lote",;					//Titulo ENG
				"Lote do Titulo",;		//Descricao
				"Lote do Titulo",;		//Descricao SPA
				"Lote do Titulo",;		//Descricao ENG
				"!@",;				//Picture
				"",;		  				//VALID
				cUsadoObr,;			//USADO
				"",;						//RELACAO
				"",;						//F3
				0,;							//NIVEL
				"├ю",;						//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"S",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;			   			//CBOX
				"",;			  			//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"S",;						//PYME
				"N",;						//IDXSRV
				"N",;						//ORTOGRA
				"N"})						//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLF"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLF"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LF_OPCDESC"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLF             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SLF",;								//Arquivo
			cOrdem,;									//Ordem
			"LF_OPCDESC",;								//Campo
			"N",;										//Tipo
			1,;											//Tamanho
			0,;											//Decimal
			"Opc.Desconto",;							//Titulo				//"PaМs"
			"Opc.Desconto",;							//Titulo SPA
			"Opc.Desconto",;							//Titulo ENG
			"Opcao de desconto",;						//Descricao				//"PaМs do vendedor"
			"Opcao de desconto",;						//Descricao SPA
			"Opcao de desconto",;		 				//Descricao ENG
			"9",;										//Picture
			"",;										//VALID
			cUsadoNao,;									//USADO
			"",;										//RELACAO
			"",;										//F3
			0,;											//NIVEL
			"▓A",;										//RESERV
			"",;										//CHECK
			"",;										//TRIGGER
			"",;										//PROPRI
			"",;										//BROWSE
			"V",;										//VISUAL
			"R",;										//CONTEXT
			"",;										//OBRIGAT
			"",;										//VLDUSER
			"",;		  								//CBOX
			"",;		 								//CBOX SPA
			"",;			 					  		//CBOX ENG
			"",;								  		//PICTVAR
			"",;								  		//WHEN
			"",;								  		//INIBRW
			"",;								  		//SXG
			"",;								   		//FOLDER
			"S",;								   		//PYME
			"N",;								   		//IDXSRV
			"N",;										//ORTOGRA
			"N"})								   		//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SB1"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SB1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("B1_IAT"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SB1             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SB1",;								//Arquivo
				cOrdem,;									//Ordem
				"B1_IAT",;									//Campo
				"C",;										//Tipo
				1,;											//Tamanho
				0,;											//Decimal
				"Trunc ou Arr",;							//Titulo				//"PaМs"
				"Trunc ou Arr",;							//Titulo SPA
				"Trunc ou Arr",;							//Titulo ENG
				"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao				//"PaМs do vendedor"
				"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao SPA
				"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao ENG
				"",;										//Picture
				"",;										//VALID
				cUsadoObr,;							//USADO
				"",;										//RELACAO
				"",;										//F3
				0,;											//NIVEL
				"",;										//RESERV
				"",;										//CHECK
				"",;										//TRIGGER
				"",;										//PROPRI
				"",;										//BROWSE
				"A",;										//VISUAL
				"R",;										//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"A=Arredondamento;T=Truncamento",;		  	//CBOX
				"",;		 								//CBOX SPA
				"",;			 					  		//CBOX ENG
				"",;								  		//PICTVAR
				"",;								  		//WHEN
				"",;								  		//INIBRW
				"",;								  		//SXG
				"",;								   		//FOLDER
				"S",;								   		//PYME
				"N",;								   		//IDXSRV
				"N",;										//ORTOGRA
				"N"})								   		//IDXFLD
EndIf


//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("B1_IPPT"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SB1             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SB1",;								//Arquivo
			cOrdem,;									//Ordem
			"B1_IPPT",;									//Campo
			"C",;										//Tipo
			1,;											//Tamanho
			0,;											//Decimal
			"Prop ou Terc",;							//Titulo				//"PaМs"
			"Prop ou Terc",;							//Titulo SPA
			"Prop ou Terc",;							//Titulo ENG
			"Indicador de ProduГЦo Propria ou de Terceiro (IPPT)", ;		//Descricao				//"PaМs do vendedor"
			"Indicador de ProduГЦo Propria ou de Terceiro (IPPT)", ;		//Descricao SPA
			"Indicador de ProduГЦo Propria ou de Terceiro (IPPT)", ;		//Descricao ENG
			"",;										//Picture
			"",;										//VALID
			cUsadoObr,;							//USADO
			"",;										//RELACAO
			"",;										//F3
			0,;											//NIVEL
			"",;										//RESERV
			"",;										//CHECK
			"",;										//TRIGGER
			"",;										//PROPRI
			"",;										//BROWSE
			"A",;										//VISUAL
			"R",;										//CONTEXT
			"",;										//OBRIGAT
			"",;										//VLDUSER
			"P=Propria;T=Terceiros",;		  			//CBOX
			"",;		 								//CBOX SPA
			"",;			 					  		//CBOX ENG
			"",;								  		//PICTVAR
			"",;								  		//WHEN
			"",;								  		//INIBRW
			"",;								  		//SXG
			"",;								   		//FOLDER
			"S",;								   		//PYME
			"N",;								   		//IDXSRV
			"N",;										//ORTOGRA
			"N"})								   		//IDXFLD
	
EndIf


//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("B1_SITTRIB"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SB1             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SB1",;								//Arquivo
				cOrdem,;									//Ordem
				"B1_SITTRIB",;									//Campo
				"C",;										//Tipo
				1,;											//Tamanho
				0,;											//Decimal
				"Sit Trib",;								//Titulo				//"PaМs"
				"Sit Trib",;								//Titulo SPA
				"Sit Trib",;								//Titulo ENG
				"Situacao Tributaria", ;					//Descricao				//"PaМs do vendedor"
				"Situacao Tributaria", ;					//Descricao SPA
				"Situacao Tributaria", ;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID
				cUsadoObr,;							//USADO
				"",;										//RELACAO
				"",;										//F3
				0,;											//NIVEL
				"",;										//RESERV
				"",;										//CHECK
				"",;										//TRIGGER
				"",;										//PROPRI
				"",;										//BROWSE
				"A",;										//VISUAL
				"R",;										//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;							  			//CBOX
				"",;		 								//CBOX SPA
				"",;			 					  		//CBOX ENG
				"",;								  		//PICTVAR
				"",;								  		//WHEN
				"",;								  		//INIBRW
				"",;								  		//SXG
				"",;								   		//FOLDER
				"S",;								   		//PYME
				"N",;								   		//IDXSRV
				"N",;										//ORTOGRA
				"N"})								   		//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SBI"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SBI"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("BI_IAT"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SBI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SBI",;								//Arquivo
				cOrdem,;									//Ordem
				"BI_IAT",;									//Campo
				"C",;										//Tipo
				1,;											//Tamanho
				0,;											//Decimal
				"Trunc ou Arr",;							//Titulo				//"PaМs"
				"Trunc ou Arr",;							//Titulo SPA
				"Trunc ou Arr",;							//Titulo ENG
				"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao				//"PaМs do vendedor"
				"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao SPA
				"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao ENG
				"",;										//Picture
				"",;										//VALID
				cUsadoObr,;							//USADO
				"",;										//RELACAO
				"",;										//F3
				0,;											//NIVEL
				"",;										//RESERV
				"",;										//CHECK
				"",;										//TRIGGER
				"",;										//PROPRI
				"",;										//BROWSE
				"A",;										//VISUAL
				"R",;										//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"A=arredondamento;T=Truncamento",;		  	//CBOX
				"",;		 								//CBOX SPA
				"",;			 					  		//CBOX ENG
				"",;								  		//PICTVAR
				"",;								  		//WHEN
				"",;								  		//INIBRW
				"",;								  		//SXG
				"",;								   		//FOLDER
				"S",;								   		//PYME
				"N",;								   		//IDXSRV
				"N",;										//ORTOGRA
				"N"})								   		//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("BI_IPPT"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SBI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SBI",;								//Arquivo
				cOrdem,;									//Ordem
				"BI_IPPT",;									//Campo
				"C",;										//Tipo
				1,;											//Tamanho
				0,;											//Decimal
				"Prop ou Terc",;							//Titulo				//"PaМs"
				"Prop ou Terc",;							//Titulo SPA
				"Prop ou Terc",;							//Titulo ENG
				"Indicador de ProduГЦo Propria ou de Terceiro (IPPT)", ;		//Descricao				//"PaМs do vendedor"
				"Indicador de ProduГЦo Propria ou de Terceiro (IPPT)", ;		//Descricao SPA
				"Indicador de ProduГЦo Propria ou de Terceiro (IPPT)", ;		//Descricao ENG
				"",;										//Picture
				"",;										//VALID
				cUsadoObr,;							//USADO
				"",;										//RELACAO
				"",;										//F3
				0,;											//NIVEL
				"",;										//RESERV
				"",;										//CHECK
				"",;										//TRIGGER
				"",;										//PROPRI
				"",;										//BROWSE
				"A",;										//VISUAL
				"R",;										//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"P=Propria;T=Terceiros",;		  			//CBOX
				"",;		 								//CBOX SPA
				"",;			 					  		//CBOX ENG
				"",;								  		//PICTVAR
				"",;								  		//WHEN
				"",;								  		//INIBRW
				"",;								  		//SXG
				"",;								   		//FOLDER
				"S",;								   		//PYME
				"N",;								   		//IDXSRV
				"N",;										//ORTOGRA
				"N"})								   		//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("BI_SITTRIB"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SBI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SBI",;								//Arquivo
				cOrdem,;									//Ordem
				"BI_SITTRIB",;									//Campo
				"C",;										//Tipo
				1,;											//Tamanho
				0,;											//Decimal
				"Sit Trib",;							//Titulo				//"PaМs"
				"Sit Trib",;							//Titulo SPA
				"Sit Trib",;							//Titulo ENG
				"Situacao Tributaria", ;		//Descricao				//"PaМs do vendedor"
				"Situacao Tributaria", ;		//Descricao SPA
				"Situacao Tributaria", ;		//Descricao ENG
				"",;										//Picture
				"",;										//VALID
				cUsadoObr,;							//USADO
				"",;										//RELACAO
				"",;										//F3
				0,;											//NIVEL
				"",;										//RESERV
				"",;										//CHECK
				"",;										//TRIGGER
				"",;										//PROPRI
				"",;										//BROWSE
				"A",;										//VISUAL
				"R",;										//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;		  			//CBOX
				"",;		 								//CBOX SPA
				"",;			 					  		//CBOX ENG
				"",;								  		//PICTVAR
				"",;								  		//WHEN
				"",;								  		//INIBRW
				"",;								  		//SXG
				"",;								   		//FOLDER
				"S",;								   		//PYME
				"N",;								   		//IDXSRV
				"N",;										//ORTOGRA
				"N"})								   		//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SFI"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SFI"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("FI_DTREDZ"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SFI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SFI",;								//Arquivo
				cOrdem,;									//Ordem
				"FI_DTREDZ",;									//Campo
				"D",;										//Tipo
				8,;											//Tamanho
				0,;											//Decimal
				"Dt. ReduГЦo Z",;							//Titulo				//"PaМs"
				"Dt. ReduГЦo Z",;							//Titulo SPA
				"Dt. ReduГЦo Z",;							//Titulo ENG
				"Data Reducao Z", ;		//Descricao				//"PaМs do vendedor"
				"Data Reducao Z", ;		//Descricao SPA
				"Data Reducao Z", ;		//Descricao ENG
				"@D",;										//Picture
				"",;										//VALID
				cUsadoObr,;							//USADO
				"",;										//RELACAO
				"",;										//F3
				0,;											//NIVEL
				"",;										//RESERV
				"",;										//CHECK
				"",;										//TRIGGER
				"",;										//PROPRI
				"",;										//BROWSE
				"A",;										//VISUAL
				"R",;										//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;							  			//CBOX
				"",;		 								//CBOX SPA
				"",;			 					  		//CBOX ENG
				"",;								  		//PICTVAR
				"",;								  		//WHEN
				"",;								  		//INIBRW
				"",;								  		//SXG
				"",;								   		//FOLDER
				"S",;								   		//PYME
				"N",;								   		//IDXSRV
				"N",;										//ORTOGRA
				"N"})								   		//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("FI_HRREDZ"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SFI             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SFI",;								//Arquivo
				cOrdem,;									//Ordem
				"FI_HRREDZ",;									//Campo
				"C",;										//Tipo
				6,;											//Tamanho
				0,;											//Decimal
				"Hr. ReduГЦo Z" ,;							//Titulo				//"PaМs"
				"Hr. ReduГЦo Z" ,;							//Titulo SPA
				"Hr. ReduГЦo Z" ,;							//Titulo ENG
				"Hr. ReduГЦo Z" ,;		//Descricao				//"PaМs do vendedor"
				"Hr. ReduГЦo Z" ,;		//Descricao SPA
				"Hr. ReduГЦo Z" ,;		//Descricao ENG
				"99:99:99",;										//Picture
				"",;										//VALID
				cUsadoObr,;							//USADO
				"",;										//RELACAO
				"",;										//F3
				0,;											//NIVEL
				"",;										//RESERV
				"",;										//CHECK
				"",;										//TRIGGER
				"",;										//PROPRI
				"",;										//BROWSE
				"A",;										//VISUAL
				"R",;										//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;							  			//CBOX
				"",;		 								//CBOX SPA
				"",;			 					  		//CBOX ENG
				"",;								  		//PICTVAR
				"",;								  		//WHEN
				"",;								  		//INIBRW
				"",;								  		//SXG
				"",;								   		//FOLDER
				"S",;								   		//PYME
				"N",;								   		//IDXSRV
				"N",;										//ORTOGRA
				"N"})								   		//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL1"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L1_CONTDOC"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SL1             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{'SL1',;
				cOrdem,;
				'L1_CONTDOC',;
				'C',;
				6,;
				0,;
				'N ╨ Cont Doc',;
				'N ╨ Cont Doc',;
				'N ╨ Cont Doc',;
				'Numero Contador do Docume',;
				'Numero Contador do Docume',;
				'Numero Contador do Docume',;
				'',;
				'',;
				'──────────────═',;
				'',;
				'',;
				1,;
				'Чю',;
				'',;
				'',;
				'U',;
				'N',;
				'V',;
				'R',;
				' ',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L1_CONTONF"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SL1             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{'SL1',;
				cOrdem,;
				'L1_CONTONF',;
				'C',;
				6,;
				0,;
				'N╟ Op. Nao F',;
				'N╟ Op. Nao F',;
				'N╟ Op. Nao F',;
				'Numero Op. Nao Fiscal',;
				'Numero Op. Nao Fiscal',;
				'Numero Op. Nao Fiscal',;
				'',;
				'',;
				'──────────────═',;
				'',;
				'',;
				1,;
				'Чю',;
				'',;
				'',;
				'U',;
				'N',;
				'V',;
				'R',;
				' ',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIF

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L1_CONTRG"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SL1             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{'SL1',;
				cOrdem,;
				'L1_CONTRG',;
				'C',;
				6,;
				0,;
				'N╨ Rel. Gere',;
				'N╨ Rel. Gere',;
				'N╨ Rel. Gere',;
				'Numero Rel. Gerenciais',;
				'Numero Rel. Gerenciais',;
				'Numero Rel. Gerenciais',;
				'',;
				'',;
				'──────────────═',;
				'',;
				'',;
				1,;
				'Чю',;
				'',;
				'',;
				'U',;
				'N',;
				'V',;
				'R',;
				' ',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L1_CONTCDC"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SL1             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{'SL1',;
				cOrdem,;
				'L1_CONTCDC',;
				'C',;
				6,;
				0,;
				'N╨ Com Cre D',;
				'N╨ Com Cre D',;
				'N╨ Com Cre D',;
				'Numero Com. Cred. Debito',;
				'Numero Com. Cred. Debito',;
				'Numero Com. Cred. Debito',;
				'',;
				'',;
				'──────────────═',;
				'',;
				'',;
				1,;
				'Чю',;
				'',;
				'',;
				'U',;
				'N',;
				'V',;
				'R',;
				' ',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIF

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L1_TABELA"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SL1             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SL1",;								//Arquivo
				cOrdem,;									//Ordem
				"L1_TABELA",;								//Campo
				"C",;										//Tipo
				3,;											//Tamanho
				0,;											//Decimal
				"Tabela",;									//Titulo				//"PaМs"
				"Tabela",;	 								//Titulo SPA
				"Tabela",;									//Titulo ENG
				"Tabela de preco",;							//Descricao				//"PaМs do vendedor"
				"Tabela de preco",;							//Descricao SPA
				"Tabela de preco",;			 				//Descricao ENG
				"@!",;										//Picture
				"",;										//VALID
				cUsadoNao,;							//USADO
				"",;										//RELACAO
				"DA0",;										//F3
				0,;											//NIVEL
				"▓A",;										//RESERV
				"",;										//CHECK
				"",;										//TRIGGER
				"",;										//PROPRI
				"",;										//BROWSE
				"V",;										//VISUAL
				"R",;										//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;		  								//CBOX
				"",;		 								//CBOX SPA
				"",;			 					  		//CBOX ENG
				"",;								  		//PICTVAR
				"",;								  		//WHEN
				"",;								  		//INIBRW
				"",;								  		//SXG
				"",;								   		//FOLDER
				"S",;								   		//PYME
				"N",;								   		//IDXSRV
				"N",;										//ORTOGRA
				"N"})								   		//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLQ"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLQ"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LQ_CONTDOC"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLQ             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{'SLQ',;
				cOrdem,;
				'LQ_CONTDOC',;
				'C',;
				6,;
				0,;
				'N ╨ Cont Doc',;
				'N ╨ Cont Doc',;
				'N ╨ Cont Doc',;
				'Numero Contador do Docume',;
				'Numero Contador do Docume',;
				'Numero Contador do Docume',;
				'',;
				'',;
				cUsadoNao,;
				'',;
				'',;
				1,;
				'Чю',;
				'',;
				'',;
				'U',;
				'N',;
				'V',;
				'R',;
				' ',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LQ_CONTONF"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLQ             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{'SLQ',;
				cOrdem,;
				'LQ_CONTONF',;
				'C',;
				6,;
				0,;
				'N╟ Op. Nao F',;
				'N╟ Op. Nao F',;
				'N╟ Op. Nao F',;
				'Numero Op. Nao Fiscal',;
				'Numero Op. Nao Fiscal',;
				'Numero Op. Nao Fiscal',;
				'',;
				'',;
				cUsadoNao,;
				'',;
				'',;
				1,;
				'Чю',;
				'',;
				'',;
				'U',;
				'N',;
				'V',;
				'R',;
				' ',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIF

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LQ_CONTRG"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLQ             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{'SLQ',;
				cOrdem,;
				'LQ_CONTRG',;
				'C',;
				6,;
				0,;
				'N╨ Rel. Gere',;
				'N╨ Rel. Gere',;
				'N╨ Rel. Gere',;
				'Numero Rel. Gerenciais',;
				'Numero Rel. Gerenciais',;
				'Numero Rel. Gerenciais',;
				'',;
				'',;
				cUsadoNao,;
				'',;
				'',;
				1,;
				'Чю',;
				'',;
				'',;
				'U',;
				'N',;
				'V',;
				'R',;
				' ',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LQ_CONTCDC"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLQ             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{'SLQ',;
				cOrdem,;
				'LQ_CONTCDC',;
				'C',;
				6,;
				0,;
				'N╨ Com Cre D',;
				'N╨ Com Cre D',;
				'N╨ Com Cre D',;
				'Numero Com. Cred. Debito',;
				'Numero Com. Cred. Debito',;
				'Numero Com. Cred. Debito',;
				'',;
				'',;
				cUsadoNao,;
				'',;
				'',;
				1,;
				'Чю',;
				'',;
				'',;
				'U',;
				'N',;
				'V',;
				'R',;
				' ',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIF

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LQ_TABELA"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLQ             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SLQ",;								//Arquivo
				cOrdem,;									//Ordem
				"LQ_TABELA",;								//Campo
				"C",;										//Tipo
				3,;											//Tamanho
				0,;											//Decimal
				"Tabela",;									//Titulo				//"PaМs"
				"Tabela",;	 								//Titulo SPA
				"Tabela",;									//Titulo ENG
				"Tabela de preco",;							//Descricao				//"PaМs do vendedor"
				"Tabela de preco",;							//Descricao SPA
				"Tabela de preco",;			 				//Descricao ENG
				"@!",;										//Picture
				"",;										//VALID
				cUsadoNao,;							//USADO
				"",;										//RELACAO
				"DA0",;										//F3
				0,;											//NIVEL
				"▓A",;										//RESERV
				"",;										//CHECK
				"",;										//TRIGGER
				"",;										//PROPRI
				"",;										//BROWSE
				"V",;										//VISUAL
				"R",;										//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;		  								//CBOX
				"",;		 								//CBOX SPA
				"",;			 					  		//CBOX ENG
				"",;								  		//PICTVAR
				"",;								  		//WHEN
				"",;								  		//INIBRW
				"",;								  		//SXG
				"",;								   		//FOLDER
				"S",;								   		//PYME
				"N",;								   		//IDXSRV
				"N",;										//ORTOGRA
				"N"})								   		//IDXFLD
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLG"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLG"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LG_PVAUTNF"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLG             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{'SLG',;
				cOrdem,;
				'LG_PVAUTNF',;
				'L',;
				1,;
				0,;
				'AUTORIZA NF',;
				'AUTOR. FACT.',;
				'AUTORIZA NF',;
				'PDV AUTORIZADO EMITIR NF',;
				'PDV AUTOR. EMIT. FACTURA',;
				'PDV AUTORIZADO EMITIR NF',;
				'@!',;
				'',;
				'─└─────────────',;
				'.F.',;
				'',;
				1,;
				'Чю',;
				'',;
				'',;
				'U',;
				'N',;
				'A',;
				'R',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})  
EndIf			

//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
cOrdem  := Soma1(cOrdem)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LG_IMPCUFA"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SLG             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aSX3,{"SLG",;											  					//Arquivo
				cOrdem				,;				  						 		//Ordem
				"LG_IMPCUFA"   		,;		   								 		//Campo
				"L"	         		,;				   								//Tipo
				1		 			,;					 							//Tamanho
				0					,;					 							//Decimal
				"Imp Cup Fat"  		,;											    //Titulo
				""					,;	 											//Titulo SPA
				""					,;	  											//Titulo ENG
				"Imprime Cupom e Fatura"	,;								    	//Descricao
				""					,;												//Descricao SPA
				""					,;												//Descricao ENG
				"" 					,;												//Picture
				""					,;												//VALID
				"──────────────═"   ,;				   								//USADO 
				""					,;					  							//RELACAO - default
				""					,;					 							//F3
				1					,;											   	//NIVEL
				"Чю"	            ,;			   									//RESERV 
				""					,;					 							//CHECK
				""					,;												//TRIGGER
				"U"					,;					  							//PROPRI
				"N"	  				,;					 							//BROWSE
				"A"   				,;												//VISUAL
				"R"	  				,;				   								//CONTEXT
				""					,;												//OBRIGAT
				""					,;												//VLDUSER
				""					,;												//CBOX
				""					,;				   								//CBOX SPA
				""					,;					  							//CBOX ENG
				""					,;												//PICTVAR
				""					,;												//WHEN
				""					,;					  							//INIBRW
				""					,;												//SXG
				""					,;							  					//FOLDER
				"S"      		    ,;												//PYME
				""                  ,;                                              //IDXSRV
				"N"                 ,;                                              //ORTOGRA
				"N"                 ,;                                              //IDXFLD
				""                  ,;                                              //CONDSQL
				""                  })                                              //CHKSQL				                               
EndIf
     
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Obtendo a Proxima Ordem disponivel na tabela  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL4"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL4"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se o campo ja' existe na tabela	  |
//юддддддддддддддддддддддддддддддддддддддддддддддды
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L4_CHEQID"))     
	//зддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizando os campos da Tabela SL4             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддды	
	Aadd(aSX3,{'SL4',;
				cOrdem,;
				'L4_CHEQID',;
				'C',;
				1,;
				0,;
				'ID Cheque',;
				'ID Cheque',;
				'Check ID',;
				'Identific. Cheque',;
				'Identific. Cheque',;
				'Check Identification',;
				'@!',;
				'',;
				'──────────────═',;
				'',;
				'',;
				1,;
				'Чю',;
				'',;
				'',;
				'U',;
				'S',;
				'A',;
				'R',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''}) 
EndIf
			
ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(DbSeek(aSX3[i,3]))
			lSX3	:= .T.
			If !(aSX3[i,1]$cLogAlias)
				cLogAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0008) // "Atualizando Dicionario de Dados..."
		Endif
	EndIf
Next i

AAdd( aSX3C , {"SF2"	, "X3_TAMANHO"	, "F2_NFCUPOM"	, 12				})
AAdd( aSX3C , {"SLQ"	, "X3_VALID"	, "LQ_CLIENTE"	, 'Lj7ValCli() .AND. ExistCpo("SA1", M->LQ_CLIENTE+PADR(M->LQ_LOJA,2))' })
AAdd( aSX3C , {"MB1"	, "X3_TAMANHO"	, "MB1_NF"		, 9					})
AAdd( aSX3C , {"MA8"	, "X3_VALID"	, "MA8_CODEMP"	, 'LjxPosSA1()'		})
AAdd( aSX3C , {"ACO"	, "X3_VALID"	, "ACO_PERDES"	, "(M->ACO_PERDES >= 0) .AND. (M->ACO_PERDES < 100)" })
AAdd( aSX3C , {"ACP"	, "X3_VALID"	, "ACP_PERDES"	, "(M->ACP_PERDES >= 0) .AND. (M->ACP_PERDES < 100)" })
AAdd( aSX3C , {"SLR"	, "X3_PYME"		, "LR_LOTECTL"	, "S" })
AAdd( aSX3C , {"SLR"	, "X3_PYME"		, "LR_NLOTE"	, "S" })


DbSelectArea("SX3")
DbSetOrder(2)
For i := 1 To Len(aSX3C)
	If DbSeek( aSX3C[i][3]) .AND. (aSX3C[i][4] <> &(aSX3C[i][2]))
		If !(aSX3C[i,1]$cLogAlias)
			lSX3 := .T.		
			cLogAlias += aSX3C[i,1]+"/"
			aAdd(aArqUpd,aSX3C[i,1])
		EndIf		
		RecLock("SX3",.F.)
		FieldPut(FieldPos(aSX3C[i][2]),aSX3C[i][4])		
		MsUnLock()
	EndIf
Next i

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAtualiza a estrutura do banco de dados, conforme o dicionАrioЁ
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	
	X31UpdTable(aArqUpd[nx])
	
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",;
				". Verifique a integridade do dicionario e da tabela."+;
				aArqUpd[nx] + "Continuar",{"Continuar"},2)
	EndIf
	Conout( dtoc( Date() )+" "+Time()+" Fim Atualizando Estruturas "+aArqUpd[nx])
Next nX
	
If lSX3
	cTexto := STR0015 +  CHR(10) + cLogAlias+CHR(13)+CHR(10) //"Tabelas alteradas com sucesso"
EndIf

Return cTexto

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁModAtuSX5  ЁAutor  Ё Vendas Cliente       Ё Data Ё 18/03/08 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Efetua a manutenГЦo da tabela SX5                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё GenИrico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function ModAtuSX5()
Local aSX5   := {}							//Array que contem as informacoes das tabelas
Local aEstrut:= {}							//Array que contem a estrutura da tabela SX2
Local i      := 0							//Contador para laco
Local j      := 0							//Contador para laco
Local cTexto := ''							//Retorno da funcao, sera utilizado pela funcao chamadora
Local cAlias := ''     						//Nome da tabela

aEstrut:= {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

/******************************************************************************************
* Adiciona as informacoes das tabelas num array, para trabalho posterior
*******************************************************************************************/
aAdd(aSX5,{	"  ",; 									//Filial
			"24    ",;								//Tabela
			"VP",;									//Chave
			"VALE PRESENTE",;						//Descricao
			"VALE PRESENTE",;						//Descricao SPA
			"VALE PRESENTE" })						//Descricao ENG

aAdd(aSX5,{	"  ",; 							//Filial
			"01    ",;						//Tabela
			"DAV",;							//Chave
			"000000",;						//Descricao
			"000000",;						//Descricao SPA
			"000000" })						//Descricao ENG
			
aAdd(aSX5,{	"  ",; 							//Filial
			"01    ",;						//Tabela
			"PRE",;							//Chave
			"000000",;						//Descricao
			"000000",;						//Descricao SPA
			"000000" })						//Descricao ENG			

ProcRegua(Len(aSX5))

/*******************************************************************************************
Realiza a inclusao das tabelas
*******************************************/
dbSelectArea("SX5")
SX5->( dbSetOrder(1) )

For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If SX5->( !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3]) )
			If !(aSX5[i,1]$cAlias)
				cAlias += aSX5[i,1]+"/"
			EndIf
			RecLock("SX5",.T.) //Adiciona registro
			For j:=1 To Len(aSX5[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...")
		EndIf
	EndIf
Next i

Return cTexto

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁModAtuSX6 Ё Autor Ё  Vendas e CRM    		Ё Data Ё09/06/2009Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Funcao de processamento da gravacao do SX6                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё UPDLOJ17				                                      Ё╠╠
╠╠юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Static Function ModAtuSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= {	"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

AADD(aSx6,{	"  ","MV_LJVALEP","L",;
			STR0030,;		//"Define se utiliza Vale Presente"
			STR0030,;
			STR0030,;
			"","","","","","","T","T","T","S","S"})
			
//			


DbSelectArea("SX6")
DbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			If !(aSX6[i,2]$cAlias)
				If lSx6
					cAlias += " / "
				EndIf
				cAlias += aSX6[i,2]
			EndIf
			lSX6	:= .T.
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Parametros...")
		EndIf
	EndIf
Next i

If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades: '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁModAtuSXB  ЁAutor  Ё Vendas Cliente       Ё Data Ё 18/03/08 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Efetua a manutenГЦo da tabela SXB                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё GenИrico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function ModAtuSXB()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM 

Local aSXB   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXB   := .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

aAdd(aSXB,{"MDD001","1","01","DB","Vales-Presentes","Vales-Presentes","Vales-Presentes","MDD"})
aAdd(aSXB,{"MDD001","2","01","01","Codigo","Codigo","Codigo",""} )
aAdd(aSXB,{"MDD001","4","01","01","Codigo","Codigo","Codigo","MDD_CODIGO"} )
aAdd(aSXB,{"MDD001","4","01","02","Valor","Valor","Valor","MDD_VALOR"} )
aAdd(aSXB,{"MDD001","4","01","03","Produto","Produto","Produto","MDD_PROD"} )
aAdd(aSXB,{"MDD001","4","01","04","Inicio Vig.","Inicio Vig.","Inicio Vig.","MDD_DTINI"} )
aAdd(aSXB,{"MDD001","4","01","05","Fim Vig.","Fim Vig.","Fim Vig.","MDD_DTFIM"} )
aAdd(aSXB,{"MDD001","5","01","","","","","MDD->MDD_CODIGO"} )
aAdd(aSXB,{"MDD001","6","01","","","","","MDD->MDD_STATUS=='1'"} )

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			lSXB := .T.
			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			EndIf

			RecLock("SXB",.T.)
	   
			For j:=1 To Len(aSXB[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			IncProc("Atualizando Consultas Padroes...")
		EndIf
	EndIf
Next i

If lSXB
	cTexto := 'Consultas Padroes Atualizadas : '+cAlias+CRLF
EndIf

Return cTexto


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁModAtuSIX  ЁAutor  Ё Vendas Cliente       Ё Data Ё 18/03/08 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Efetua a manutenГЦo da tabela SIX                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё GenИrico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function ModAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''						//String para msg ao fim do processo
Local lSix      := .F.                      //Verifica se houve atualizacao
Local aSix      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SiX
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco
Local cAlias    := ''						//Alias para tabelas
Local lDelInd   := .F.
/*********************************************************************************************
Define estrutura do array
*********************************************************************************************/
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3",;
		   "NICKNAME","SHOWPESQ"}

aAdd( aSIX,{"MDL",;   										//Indice
			"1",;                 								//Ordem
			"MDL_FILIAL+MDL_NFCUP+MDL_SERIE+MDL_CUPOM+MDL_SERCUP",; //Chave
			STR0048,;						//Descicao Port. //"NFCup+Serie+Cupom+SerieCupom"
			STR0048,;						//Descicao Spa. //"NFCup+Serie+Cupom+SerieCupom"
			STR0048,;						//Descicao Eng. //"NFCup+Serie+Cupom+SerieCupom"
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd( aSIX,{"MDL",;   										//Indice
			"2",;                 								//Ordem
			"MDL_FILIAL+MDL_CUPOM+MDL_SERCUP+MDL_NFCUP+MDL_SERIE",; //Chave
			STR0049,;						//Descicao Port. //"Cupom+SerieCupom+NFCup+Serie"
			STR0049,;						//Descicao Spa. //"Cupom+SerieCupom+NFCup+Serie"
			STR0049,;						//Descicao Eng. //"Cupom+SerieCupom+NFCup+Serie"
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd( aSIX,{"MDD",;   											//Indice
			"1",;                 								//Ordem
			"MDD_FILIAL+MDD_CODIGO",;  							//Chave
			"Codigo do Vale Presente",;							//Descicao Port.
			"Codigo do Vale Presente",;							//Descicao Spa.
			"Codigo do Vale Presente",;							//Descicao Eng.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd( aSIX,{"MDD",;   						  					//Indice
			"2",;                 								//Ordem
			"MDD_FILIAL+MDD_SERIR+MDD_DOCR+MDD_PDVR",;			//Chave
			"Serie + Nota Fiscal + Numero PDV",;				//Descicao Port.
			"Serie + Nota Fiscal + Numero PDV",;				//Descicao Spa.
			"Serie + Nota Fiscal + Numero PDV",;				//Descicao Eng.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd(aSIX,{"SE1",;
			"L",;
			"E1_FILIAL+E1_DOCTEF",;
			"Numero Sitef",;
			"Numero Sitef",;
			"Numero Sitef",;
			"N",;
			"",;
			"idxFINA01",;
			"N"})

aAdd( aSIX,{"MDI",;   															//Indice
			"1",;                 												//Ordem
			"MDI_FILIAL+MDI_NUMORC+MDI_ESTACA+MDI_SITUA",;						//Chave
			"Orcamento + Estacao + Situacao",;									//Descicao Port.
			"Orcamento + Estacao + Situacao",;									//Descicao Spa.
			"Orcamento + Estacao + Situacao",;									//Descicao Eng.
			"S",; 																//Proprietario
			"",;  																//F3
			"",;  																//NickName
			"S"}) 																//ShowPesq  

aAdd( aSIX,{"MDJ",;   															//Indice
			"1",;                 												//Ordem
			"MDJ_FILIAL+MDJ_DOC+MDJ_SERIE+MDJ_CLIENT+MDJ_LOJA",;				//Chave
			"Doc + Serie + Cliente + Loja",;									//Descicao Port.
			"Doc + Serie + Cliente + Loja",;									//Descicao Spa.
			"Doc + Serie + Cliente + Loja",;									//Descicao Eng.
			"S",; 																//Proprietario
			"",;  																//F3
			"",;  																//NickName
			"S"}) 																//ShowPesq  

aAdd( aSIX,{"MDJ",;   															//Indice
			"2",;                 												//Ordem
			"MDJ_FILIAL+MDJ_SITUA",;											//Chave
			"Situacao",;														//Descicao Port.
			"Situacao",;														//Descicao Spa.
			"Situacao",;														//Descicao Eng.
			"S",; 																//Proprietario
			"",;  																//F3
			"",;  																//NickName
			"S"}) 																//ShowPesq  
			
aAdd( aSIX,{"MDK",;   															//Indice
			"1",;                 												//Ordem
			"MDK_FILIAL+MDK_DOC+MDK_SERIE+MDK_CLIENT+MDK_LOJA",;//Chave
			"Doc + Serie + Cliente + Loja",;									//Descicao Port.
			"Doc + Serie + Cliente + Loja",;									//Descicao Spa.
			"Doc + Serie + Cliente + Loja",;									//Descicao Eng.
			"S",; 																//Proprietario
			"",;  																//F3
			"",;  																//NickName
			"S"}) 																//ShowPe
			
AAdd(aSIX,{	"MDM",; 												//INDICE
			"1",;													//ORDEM 
			"MDM_FILIAL + MDM_BXFILI + MDM_PREFIX + MDM_NUM + MDM_PARCEL + MDM_TIPO + MDM_SEQ + MDM_LOTE",;	//CHAVE
			"MDM_FILIAL + MDM_BXFILI + MDM_PREFIX + MDM_NUM + MDM_PARCEL + MDM_TIPO + MDM_SEQ + MDM_LOTE",;	//DESCSPA
			"MDM_FILIAL + MDM_BXFILI + MDM_PREFIX + MDM_NUM + MDM_PARCEL + MDM_TIPO + MDM_SEQ + MDM_LOTE",;	//DESCENG
			"S",;  													//PROPRI
			"",;													//F3
			"",;													//NICKNAME
			"S"})													//SHOWPESQ

AAdd(aSIX,{	"MDM",; 												//INDICE
			"2",;													//ORDEM 
			"MDM_FILIAL + MDM_LOTE",;	//CHAVE
			"MDM_FILIAL + MDM_LOTE",;	//DESCSPA
			"MDM_FILIAL + MDM_LOTE",;	//DESCENG
			"S",;  													//PROPRI
			"",;													//F3
			"",;													//NICKNAME
			"S"})													//SHOWPESQ

AAdd(aSIX,{	"MDN",; 												//INDICE
			"1",;													//ORDEM 
			"MDN_FILIAL + MDN_LOTE + MDN_GRFILI + MDN_PREFIX + MDN_NUM + MDN_PARCEL + MDN_TIPO",;	//CHAVE
			"MDN_FILIAL + MDN_LOTE + MDN_GRFILI + MDN_PREFIX + MDN_NUM + MDN_PARCEL + MDN_TIPO",;	//DESCSPA
			"MDN_FILIAL + MDN_LOTE + MDN_GRFILI + MDN_PREFIX + MDN_NUM + MDN_PARCEL + MDN_TIPO",;	//DESCENG
			"S",;  													//PROPRI
			"",;													//F3
			"",;													//NICKNAME
			"S"})													//SHOWPESQ

AAdd(aSIX,{	"MDN",; 												//INDICE
			"2",;													//ORDEM 
			"MDN_FILIAL + MDN_LOTE",;	//CHAVE
			"MDN_FILIAL + MDN_LOTE",;	//DESCSPA
			"MDN_FILIAL + MDN_LOTE",;	//DESCENG
			"S",;  													//PROPRI
			"",;													//F3
			"",;													//NICKNAME
			"S"})													//SHOWPESQ

/*********************************************************************************************
Grava as informacoes do array na tabela six
*********************************************************************************************/
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			#IFDEF TOP
				If lDelInd 
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				Endif
			#ENDIF
		EndIf
		IncProc(STR0047) //"Atualizando Мndices..."
	EndIf
Next i

If lSix
	cTexto += STR0046+cAlias+CHR(13)+CHR(10) //"мndices atualizados  : "
EndIf

Return cTexto

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁMyOpenSM0ExЁ Autor ЁMicrosiga S/A         Ё Data Ё06/09/2007Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Efetua a abertura do SM0 exclusivo                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Atualizacao FIS                                            Ё╠╠
╠╠юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso( STR0002, STR0016, { "Ok" }, 2 ) //"Atencao !" "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen )