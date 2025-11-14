#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FINC900.CH" 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFincRM01  บAutor  ณCesar A. Bianchi    บ Data ณ  30/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de uso exclusivo dos clientes que utilizam a integra-บฑฑ
ฑฑบ          ณcao Protheus x Classis Net (RM). Realiza a consulta de posi-บฑฑ
ฑฑบ          ณcao financeira do Aluno, a partir da tabela INT_ALUNO.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se InPosFin 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FincRm01()
Private cPerg1  := "FCRM01" //"INPFI1"
Private aHeader := {}
Private aHeadGet:= {}
Private aCmpTRB	:= {}
Private cArqTRB := ""
Private cIndTRB1:= ""
Private cIndTRB2:= ""
Private lPesqAlu:= ""
Private lTodos  := .T.
Private lAtraso := .F.
Private lAberto := .F.
Private lBaixado:= .F.
Private oChkBaixa
Private oChkAberto
Private oChkAtr
Private oChkTodos
Private oGetD
Private nPosPre := 0
Private nPosNum := 0
Private nPosPar := 0
Private nPosTip := 0
Private nPosVen := 0
Private nPosVal := 0
Private nPosDes := 0
Private nPosMul := 0
Private nPosSal := 0 
Private nPosJur	:= 0
Private aRotina := 	{ 	{ STR0001, "FnPosPsq" 		, 0, 1},;  	 //"Pesquisar"
						{ STR0002, "FnPosCon"		, 0, 2},;  	 //"Consultar"
						{ STR0003, "FinrRM01"		, 0, 3,}} 	 //"Imprimir"
							

if GetNewPar('MV_RMCLASS',.F.)
	if TcCanOpen('INT_ALUNO')
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAjuste do dicionario de dadosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AjustaSx()
 
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณExibe a tela de parametrosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		If Pergunte(cPerg1,.T.)	
			lPesqAlu := mv_par01 == 1
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta o arquivo TRBณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			Processa( { || FnMontaTRB(),STR0004,STR0005+ iif(lPesqAlu,STR0006,STR0007)+'...',.T. }) 
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณExibe a mBrowseณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if Select('TRB')>0
				mBrowse( 6, 1,22,75,'TRB',aHeader)	
			endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFecha a area TRB e exclui arquivos de apoioณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FnFechaTRB()
		endif
	else
		Aviso(STR0008,STR0009,{STR0010})	//"A tabela de integra็ใo INT_ALUNO nใo foi encontrada na base de dados. Entre em contato com o suporte TOTVS-Educacional."
	endif
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnMontaTRBบAutor  ณCesar A. Bianchi    บ Data ณ  30/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta o arquivo de trabalho TRB para uso na mBrowse         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso		 ณ Integracao Protheus x Classis Net                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se MontaTRB 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FnMontaTRB()
Local cQuery  := ''
                   
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrava o cursor enquanto carrega o arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o array aHeader utilizado na  mBrowseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader := {}
Aadd(aHeader,{iif(lPesqAlu,STR0011,STR0012) 	,"CODIGO"    ,"C"    ,20       ,0     ,"@!"}) //CODIGO OU NUMRA
Aadd(aHeader,{STR0014  	 						,"NOME"   	 ,"C"    ,45       ,0     ,"@!"}) //Nome

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a estrutura do arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCmpTRB := {}
Aadd( aCmpTRB, {"CODIGO"     	,"C"    ,20      ,0    })
Aadd( aCmpTRB, {"CODPESSOA"  	,"C"    ,8       ,0    })
Aadd( aCmpTRB, {"NOME"     	 	,"C"    ,45      ,0    })

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
cArqTRB := CriaTrab(aCmpTRB, .T.)		
dbUseArea(.T.,,cArqTRB,"TRB",.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o indice 1 do arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Iif(File(cIndTRB1 + OrdBagExt())    ,FErase(cIndTRB1 + OrdBagExt()     ) ,Nil)   
cIndTRB1 := CriaTrab(Nil, .F.)
IndRegua("TRB",cIndTRB1,"CODIGO",,,STR0016) //CARREGANDO MBROWSE
dbClearIndex()
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o indice 2 do arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Iif(File(cIndTRB2 + OrdBagExt())    ,FErase(cIndTRB2 + OrdBagExt()     ) ,Nil)   
cIndTRB2 := CriaTrab(Nil, .F.)
IndRegua("TRB",cIndTRB2,"NOME",,,STR0016) //'carregando mBrowse'
dbClearIndex()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAbre os indicesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSetIndex(cIndTRB1 + OrdBagExt())
dbSetIndex(cIndTRB2 + OrdBagExt())
TRB->(dbGoTop())
TRB->(dbSetOrder(2))
                    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os registros a compor o arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lPesqAlu
	cQuery := " SELECT INT.ALU_NUMRA CODIGO, INT.ALU_NOME NOME, INT.ALU_CODPESSOA CODPESSOA "
	cQuery += " FROM INT_ALUNO INT "
	//cQuery += " WHERE ALU_COLIGADA = " + substr(xFilial(),2,1)
	//cQuery += " ORDER BY INT.ALU_NOME ASC "
else
	cQuery := " SELECT SA1.A1_COD CODIGO, SA1.A1_NOME NOME, INT.ALU_CODPESSOA CODPESSOA 
	cQuery += " FROM " + retsqlname('SA1') + " SA1, INT_ALUNO INT "
	cQuery += " WHERE SA1.A1_FILIAL = '" + xFilial('SA1') + "'"
	cQuery += " 	AND SA1.A1_COD = INT.ALU_CODCFO "
	cQuery += " 	AND SA1.D_E_L_E_T_ = ' ' "
	//cQuery += " ORDER BY SA1.A1_NOME ASC "
endif
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava o resultado no arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TCQ->(dbGoTop())
IncProc(STR0005 + iif(lPesqAlu,STR0006,STR0007)+'...') //Selecionando Alunos ou Responsaveis
While TCQ->(!Eof())
    RecLock('TRB',.T.)
    TRB->CODIGO 	:= TCQ->CODIGO
    TRB->NOME   	:= TCQ->NOME
    TRB->CODPESSOA 	:= alltrim(str(TCQ->CODPESSOA))
    TRB->(msUnlock())
	TCQ->(dbSkip())
	IncProc(STR0005 + iif(lPesqAlu,STR0006,STR0007)+'...') //Selecionando Alunos ou Responsaveis
EndDo

TRB->(dbSetOrder(1))
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera o cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnPosPsq  บAutor  ณCesar A. Bianchi    บ Data ณ  30/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa e posiciona no TRB/mBrowse de acordo com a chave diบฑฑ
ฑฑบ          ณgitada. Esta pesquisa e necessaria pois a mBrowse nao esta  บฑฑ
ฑฑบ          ณutilizando um alias presente no SX2.						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se InPosPsq 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FnPosPsq()

Local aSize	   := {}	    //Array para utilizacao na configuracao de resolucao video
Local aObjects := {}		//Array para utilizacao na configuracao de resolucao video	
Local aInfo    := {}		//Array para utilizacao na configuracao de resolucao video	
Local aPosObj  := {}		//Array para utilizacao na configuracao de resolucao video	
Local aItens   := {}		//Array com os itens a serem exibidos na comboBox "Chave"	
Local cItem	   := ''		//Guarda o item escolhido pelo usuario na ComboBox "Chave"
Local cExpres  := Replicate(' ',120)		//Guarda a expressao a ser buscada no alias TRB

Local oSayKey				//Objeto do Tipo "Say" - "Chave"
Local oSayExp				//Objeto do Tipo "Say" - "Expressao"
Local oComKey				//Objeto do Tipo "ComboBox" - "Chave"
Local oGetExp				//Objeto do Tipo "Get" - "Expressao"
Local oBtnSeek              //Objeto do Tipo "Button" - "Pesquisar"
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta os itens a serem exibidos na comboBox Chaveณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aItens,iif(lPesqAlu,STR0011,STR0012))
aAdd(aItens,STR0014)   //Nome
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine orientacao conforme resolu็ใo de videoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSize := MsAdvSize(,.F.,430)
AAdd( aObjects, {  50,  70, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )
aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects )  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto do tipo "Formulario"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgSeek:= MSDIALOG():Create()
oDlgSeek:cName     := "oDlgSeek"
oDlgSeek:cCaption  := STR0001 //"Pesquisar"
oDlgSeek:nLeft     := 40
oDlgSeek:nTop      := 300
oDlgSeek:nWidth    := aSize[6]+220
oDlgSeek:nHeight   := aSize[4]/3.7
oDlgSeek:lShowHint := .F.
oDlgSeek:lCentered := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto SAY (label) "Chave"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayKey:= TSAY():Create(oDlgSeek)
oSayKey:cName := "oSayKey"
oSayKey:cCaption := STR0017 //"Chave"
oSayKey:nLeft := 15
oSayKey:nTop := 20
oSayKey:nWidth := 65
oSayKey:nHeight := 17
oSayKey:lShowHint := .F.
oSayKey:lReadOnly := .F.
oSayKey:Align := 0
oSayKey:lVisibleControl := .T.
oSayKey:lWordWrap := .F.
oSayKey:lTransparent := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto SAY (label) "Expressao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayExp:= TSAY():Create(oDlgSeek)
oSayExp:cName := "oSayExp"
oSayExp:cCaption := STR0018 //"Expressใo"
oSayExp:nLeft := 350
oSayExp:nTop := 20
oSayExp:nWidth := 65
oSayExp:nHeight := 17
oSayExp:lShowHint := .F.
oSayExp:lReadOnly := .F.
oSayExp:Align := 0
oSayExp:lVisibleControl := .T.
oSayExp:lWordWrap := .F.
oSayExp:lTransparent := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto "ComboBox" - "Chave"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oComKey:= TCOMBOBOX():Create(oDlgSeek)
oComKey:cName := "oComKey"
oComKey:nLeft := 52
oComKey:nTop := 15
oComKey:nWidth := 280
oComKey:nHeight := 23
oComKey:lShowHint := .F.
oComKey:lReadOnly := .F.
oComKey:Align := 0
oComKey:lVisibleControl := .T.  
oComKey:cVariable := "cItem"
oComKey:bSetGet := {|u| If(PCount()>0, cItem:=u, cItem) }
oComKey:bWhen :=   {|| .T. }
oComKey:aItems := aItens   
oComKey:bValid := {|| .T. }  
oComKey:nAt := 1                                                                    
oComKey:Refresh()    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto "Get" - "Expresssao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetExp:= TGET():Create(oDlgSeek)
oGetExp:cName := "oGetExp"                        
oGetExp:nLeft := 410 
oGetExp:nTop := 15
oGetExp:nWidth := 250
oGetExp:nHeight := 21
oGetExp:lShowHint := .F.
oGetExp:lReadOnly := .F.
oGetExp:Align := 0
oGetExp:cVariable := "cExpres"
oGetExp:bSetGet := {|u| If(PCount()>0,cExpres:=u,cExpres) }
oGetExp:lVisibleControl := .T.
oGetExp:lPassword := .F.
oGetExp:lHasButton := .T.
oGetExp:bChange := {|| .T. }
oGetExp:Picture := "@!"
oGetExp:bWhen   := {|| .T.}	  						


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto "Button" - "Pesquisar"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnSeek:= TButton():Create(oDlgSeek)
oBtnSeek:cName := "oBtnSeek"
oBtnSeek:cCaption := STR0001 //"Pesquisar"
oBtnSeek:nLeft := 670
oBtnSeek:nTop  := 13
oBtnSeek:nHeight := 25
oBtnSeek:nWidth := 70
oBtnSeek:lShowHint := .F.
oBtnSeek:lReadOnly := .F.
oBtnSeek:Align := 0
oBtnSeek:bAction := {|| FnPosSeek(cExpres,cItem) } 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a tela apos termino de montagem dos componetesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgSeek:Activate() 

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnPosSeek บAutor  ณCesar A. Bianchi    บ Data ณ  30/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPosiciona no TRB de acordo com a chave passada por parametroบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se InPosSeek 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FnPosSeek(cExpres,cItem)
Local cDNumra  := STR0011
Local cDCodigo := STR0012

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRe-monta indicesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('TRB')   
dbClearIndex() 
cExpres := rtrim(cExpres)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine o indice a ser utilizado conforme escolha do usuarioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if alltrim(upper(cItem)) == cDNumra .or. alltrim(upper(cItem)) == cDCodigo
	dbSetIndex(cIndTRB1 + OrdBagExt())	
else
	dbSetIndex(cIndTRB2 + OrdBagExt())
endif        

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca a chave digitadaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TRB->(dbGoTop())	
if TRB->(dbSeek(cExpres))
	oDlgSeek:End()	
else                          
	MsgInfo(STR0019) //Nใo foram encontrados registros para a expressใo pesquisada
endif

TRB->(dbSetOrder(1))
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnPosCon  บAutor  ณCesar A. Bianchi    บ Data ณ  30/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a consulta financeira do Aluno/Cliente selecionado  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se InPosCon 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FnPosCon()
Local cCod 		:= alltrim(TRB->CODIGO)
Local cNome	 	:= alltrim(TRB->NOME)
Local cCodPes	:= alltrim(TRB->CODPESSOA)
Local cEnd		:= alltrim(FnPosEnd(TRB->CODPESSOA,1))
Local cCPF		:= alltrim(iif(lPesqAlu,FnPosRes(TRB->CODIGO),FnPosEnd(TRB->CODPESSOA,2)))
Local aCmpAlt 	:= {}
Local aCols		:= {}
Local oFontBold
Local oDlgCon

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ     Monta a fonte em Negrito/Arial      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Define FONT oFontBold NAME "Arial" SIZE 7, 15  BOLD

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto do tipo "Formulario"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgCon:= MSDIALOG():Create()
oDlgCon:cName     := "oDlgSeek"
oDlgCon:cCaption  := STR0020 //"Posi็ใo Financeira"
oDlgCon:nLeft     := 120
oDlgCon:nTop      := 160
oDlgCon:nWidth    := 800
oDlgCon:nHeight   := 450
oDlgCon:lShowHint := .F.
oDlgCon:lCentered := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Detalhes do Cliente/Alunoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox1:= TGROUP():Create(oDlgCon)
oBox1:cName 	   := "oBox1"
oBox1:cCaption     := STR0021 + iif(lPesqAlu,STR0022,STR0023)
oBox1:nLeft 	   := 10
oBox1:nTop  	   := 10
oBox1:nWidth 	   := 650
oBox1:nHeight 	   := 90
oBox1:lShowHint    := .F.
oBox1:lReadOnly    := .F.
oBox1:Align        := 0
oBox1:lVisibleControl := .T. 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Codigo/Ra"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayCodigo:= TSAY():Create(oDlgCon)
oSayCodigo:cName			:= "oSayCodigo"
oSayCodigo:cCaption 		:= iif(lPesqAlu,STR0011,STR0012)
oSayCodigo:nLeft 			:= 25
oSayCodigo:nTop 			:= 30
oSayCodigo:nWidth 	   		:= 60
oSayCodigo:nHeight 			:= 15
oSayCodigo:lShowHint 		:= .F.
oSayCodigo:lReadOnly 		:= .F.
oSayCodigo:Align 			:= 0
oSayCodigo:lVisibleControl	:= .T.
oSayCodigo:lWordWrap 	  	:= .F.
oSayCodigo:lTransparent 	:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Codigo/Ra"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayNome:= TSAY():Create(oDlgCon)
oSayNome:cName			:= "oSayNome"
oSayNome:cCaption 		:= STR0014 //Nome
oSayNome:nLeft 			:= 200
oSayNome:nTop 			:= 30
oSayNome:nWidth 	   	:= 60
oSayNome:nHeight 		:= 15
oSayNome:lShowHint 		:= .F.
oSayNome:lReadOnly 		:= .F.
oSayNome:Align 			:= 0
oSayNome:lVisibleControl:= .T.
oSayNome:lWordWrap 	  	:= .F.
oSayNome:lTransparent 	:= .F.  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Endereco" ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayEnd:= TSAY():Create(oDlgCon)
oSayEnd:cName			:= "oSayEnd"
oSayEnd:cCaption 		:= STR0024 //"End:"
oSayEnd:nLeft 			:= 27
oSayEnd:nTop 			:= 53
oSayEnd:nWidth 	   		:= 60
oSayEnd:nHeight 		:= 15
oSayEnd:lShowHint 		:= .F.
oSayEnd:lReadOnly 		:= .F.
oSayEnd:Align 			:= 0
oSayEnd:lVisibleControl	:= .T.
oSayEnd:lWordWrap 	  	:= .F.
oSayEnd:lTransparent 	:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "CPF/Nome Responsavel Financeiro"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayCpf:= TSAY():Create(oDlgCon)
oSayCpf:cName			:= "oSayCpf"
oSayCpf:cCaption 		:= iif(lPesqAlu,STR0025,STR0026) 
oSayCpf:nLeft 			:= 25
oSayCpf:nTop 			:= 75
oSayCpf:nWidth 	   		:= 50
oSayCpf:nHeight 		:= 15
oSayCpf:lShowHint 		:= .F.
oSayCpf:lReadOnly 		:= .F.
oSayCpf:Align 			:= 0
oSayCpf:lVisibleControl	:= .T.
oSayCpf:lWordWrap 	  	:= .F.
oSayCpf:lTransparent 	:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Get "Codigo/Num Ra"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetCodigo:= TGET():Create(oDlgCon)
oGetCodigo:cName 	 		:= "oGetCodCli"
oGetCodigo:nLeft 	 		:= 62
oGetCodigo:nTop 	 		:= 26
oGetCodigo:nWidth 	 		:= 110
oGetCodigo:nHeight 	 		:= 20
oGetCodigo:lShowHint 		:= .F.
oGetCodigo:lReadOnly 		:= .F.
oGetCodigo:Align 	 		:= 0
oGetCodigo:lVisibleControl 	:= .T.
oGetCodigo:lPassword 		:= .F.
oGetCodigo:lHasButton		:= .F. 
oGetCodigo:cVariable 		:= "cCod"
oGetCodigo:cF3       		:= "SA1"     
oGetCodigo:bSetGet 	 		:= {|u| If(PCount()>0,cCod:=u,cCod)}
oGetCodigo:Picture   		:= PesqPict("SA1","A1_COD")
oGetCodigo:bWhen     		:= {|| .F. }   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Get "Nome"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetNome:= TGET():Create(oDlgCon)
oGetNome:cName 	 		:= "oGetNome"
oGetNome:nLeft 	 		:= 230
oGetNome:nTop 	 		:= 26
oGetNome:nWidth 	 	:= 300
oGetNome:nHeight 	 	:= 20
oGetNome:lShowHint 		:= .F.
oGetNome:lReadOnly 		:= .F.
oGetNome:Align 	 		:= 0
oGetNome:lVisibleControl:= .T.
oGetNome:lPassword 		:= .F.
oGetNome:lHasButton		:= .F. 
oGetNome:cVariable 		:= "cNome"
oGetNome:cF3       		:= "SA1"     
oGetNome:bSetGet 	 	:= {|u| If(PCount()>0,cNome:=u,cNome)}
oGetNome:Picture   		:= PesqPict("SA1","A1_NOME")
oGetNome:bWhen     		:= {|| .F. }   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Get "Endereco"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetEnd:= TGET():Create(oDlgCon)
oGetEnd:cName 	 		:= "oGetEnd"
oGetEnd:nLeft 	 		:= 62
oGetEnd:nTop 	 		:= 50
oGetEnd:nWidth 	 		:= 468
oGetEnd:nHeight 	 	:= 20
oGetEnd:lShowHint 		:= .F.
oGetEnd:lReadOnly 		:= .F.
oGetEnd:Align 	 		:= 0
oGetEnd:lVisibleControl	:= .T.
oGetEnd:lPassword 		:= .F.
oGetEnd:lHasButton		:= .F. 
oGetEnd:cVariable 		:= "cEnd"
oGetEnd:cF3       		:= "SA1"     
oGetEnd:bSetGet 	 	:= {|u| If(PCount()>0,cEnd:=u,cEnd)}
oGetEnd:Picture   		:= PesqPict("SA1","A1_NOME")
oGetEnd:bWhen     		:= {|| .F. }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Get "CPF"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetCpf:= TGET():Create(oDlgCon)
oGetCpf:cName 	 		:= "oGetCpf"
oGetCpf:nLeft 	 		:= 62
oGetCpf:nTop 	 		:= 75
oGetCpf:nWidth 	 		:= iif(lPesqAlu,300,200)
oGetCpf:nHeight 	 	:= 20
oGetCpf:lShowHint 		:= .F.
oGetCpf:lReadOnly 		:= .F.
oGetCpf:Align 	 		:= 0
oGetCpf:lVisibleControl:= .T.
oGetCpf:lPassword 		:= .F.
oGetCpf:lHasButton		:= .F. 
oGetCpf:cVariable 		:= "cCpf"
oGetCpf:cF3       		:= "SA1"     
oGetCpf:bSetGet 	 	:= {|u| If(PCount()>0,cCpf:=u,cCpf)}
oGetCpf:bWhen     		:= {|| .F. }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto "Button" - "Imprimir" ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnPrnt:= TButton():Create(oDlgCon)
oBtnPrnt:cName 		:= "oBtnPrnt"
oBtnPrnt:cCaption 	:= STR0003 //"Imprimir"
oBtnPrnt:nLeft 		:= 675
oBtnPrnt:nTop  		:= 20
oBtnPrnt:nHeight 	:= 25
oBtnPrnt:nWidth 	:= 100 
oBtnPrnt:lShowHint 	:= .F.
oBtnPrnt:lReadOnly 	:= .F.
oBtnPrnt:Align 		:= 0
oBtnPrnt:bAction	:= {|| FinrRM01()} 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto "Button" - "Sair"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnSair:= TButton():Create(oDlgCon)
oBtnSair:cName 		:= "oBtnSair"
oBtnSair:cCaption 	:= STR0027 //"Sair"
oBtnSair:nLeft 		:= 675
oBtnSair:nTop  		:= 55
oBtnSair:nHeight 	:= 25
oBtnSair:nWidth 	:= 100 
oBtnSair:lShowHint 	:= .F.
oBtnSair:lReadOnly 	:= .F.
oBtnSair:Align 		:= 0
oBtnSair:bAction	:= {|| oDlgCon:end() } 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Titulos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox2:= TGROUP():Create(oDlgCon)
oBox2:cName 	   := "oBox2"
oBox2:cCaption     := STR0028 //"Tํtulos"
oBox2:nLeft 	   := 10
oBox2:nTop  	   := 100
oBox2:nWidth 	   := 650
oBox2:nHeight 	   := 260
oBox2:lShowHint    := .F.
oBox2:lReadOnly    := .F.
oBox2:Align        := 0
oBox2:lVisibleControl := .T. 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a getDados "Titulos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeadGet := FnPosHead()
aCols 	 := FnPosNLine()
oGetD    := MsNewGetDados():New( 58, 8, 176, 326 ,2, /*cLinhaOk*/, /*cTudoOk*/,/*incremento*/,aCmpAlt,/*lVazio*/,999,/*cCampoOk*/,/*Superdel*/,/*cApagaOk*/,oDlgCon,aHeadGet,aCols)
//Alimenta a getDados
aCols 	 := FnPosLoad(cCod)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Filtro"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox3:= TGROUP():Create(oDlgCon)
oBox3:cName 	   := "oBox3"
oBox3:cCaption     := STR0029 //"Exibir tํtulos:"
oBox3:nLeft 	   := 670
oBox3:nTop  	   := 100
oBox3:nWidth 	   := 110
oBox3:nHeight 	   := 260
oBox3:lShowHint    := .F.
oBox3:lReadOnly    := .F.
oBox3:Align        := 0
oBox3:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o objeto checkBox "Todos"      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oChkTodos:= TCHECKBOX():Create(oDlgCon)
oChkTodos:cName 		:= "oChkTodos"
oChkTodos:cCaption 		:= STR0030 //"Todos"
oChkTodos:nLeft 		:= 685
oChkTodos:nTop  		:= 120
oChkTodos:nWidth 		:= 130
oChkTodos:nHeight 		:= 15
oChkTodos:lShowHint 	:= .F.
oChkTodos:lReadOnly 	:= .F.
oChkTodos:Align 		:= 0
oChkTodos:cVariable 	:= "lTodos"
oChkTodos:bSetGet 		:= {|u| If(PCount()>0,lTodos:=u,lTodos) }
oChkTodos:lVisibleControl := .T.
oChkTodos:blClicked  	:= {|| FnPosFil(1,cCod) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o objeto checkBox "Atrasados"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oChkAtr:= TCHECKBOX():Create(oDlgCon)
oChkAtr:cName 			:= "oChkAtr"
oChkAtr:cCaption 		:= STR0031 //"Em atraso"
oChkAtr:nLeft 			:= 685
oChkAtr:nTop  			:= 140
oChkAtr:nWidth 			:= 130
oChkAtr:nHeight 		:= 15
oChkAtr:lShowHint 		:= .F.
oChkAtr:lReadOnly 		:= .F.
oChkAtr:Align 			:= 0
oChkAtr:cVariable 		:= "lAtraso"
oChkAtr:bSetGet 		:= {|u| If(PCount()>0,lAtraso:=u,lAtraso) }
oChkAtr:lVisibleControl := .T.
oChkAtr:blClicked  	:= {|| FnPosFil(2,cCod) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o objeto checkBox "Aberto"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oChkAberto:= TCHECKBOX():Create(oDlgCon)
oChkAberto:cName 			:= "oChkAberto"
oChkAberto:cCaption 		:= STR0032 //"Em aberto"
oChkAberto:nLeft 			:= 685
oChkAberto:nTop  			:= 160
oChkAberto:nWidth 			:= 130
oChkAberto:nHeight 			:= 15
oChkAberto:lShowHint 		:= .F.
oChkAberto:lReadOnly 		:= .F.
oChkAberto:Align 			:= 0
oChkAberto:cVariable 		:= "lAberto"
oChkAberto:bSetGet 			:= {|u| If(PCount()>0,lAberto:=u,lAberto) }
oChkAberto:lVisibleControl 	:= .T.
oChkAberto:blClicked  		:= {|| FnPosFil(3,cCod) } 
        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o objeto checkBox "Baixados"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oChkBaixa:= TCHECKBOX():Create(oDlgCon)
oChkBaixa:cName 			:= "oChkBaixa"
oChkBaixa:cCaption 			:= STR0033 //"Baixados"
oChkBaixa:nLeft 			:= 685
oChkBaixa:nTop  			:= 180
oChkBaixa:nWidth 			:= 130
oChkBaixa:nHeight 			:= 15
oChkBaixa:lShowHint 		:= .F.
oChkBaixa:lReadOnly 		:= .F.
oChkBaixa:Align 			:= 0
oChkBaixa:cVariable 		:= "lBaixado"
oChkBaixa:bSetGet 			:= {|u| If(PCount()>0,lBaixado:=u,lBaixado) }
oChkBaixa:lVisibleControl 	:= .T.
oChkBaixa:blClicked  		:= {|| FnPosFil(4,cCod) } 
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Subtotais" ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox4:= TGROUP():Create(oDlgCon)
oBox4:cName 	   := "oBox4"
oBox4:cCaption     := STR0034 //"SubTotais"
oBox4:nLeft 	   := 10
oBox4:nTop  	   := 360
oBox4:nWidth 	   := 770
oBox4:nHeight 	   := 53
oBox4:lShowHint    := .F.
oBox4:lReadOnly    := .F.
oBox4:Align        := 0
oBox4:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Total Titulos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSaySubTot:= TSAY():Create(oDlgCon)
oSaySubTot:cName			:= "oSaySubTot"
oSaySubTot:cCaption 		:= STR0035 //"Total Titulos:"
oSaySubTot:nLeft 			:= 15
oSaySubTot:nTop 			:= 380
oSaySubTot:nWidth 	   		:= 100
oSaySubTot:nHeight 			:= 15
oSaySubTot:lShowHint 		:= .F.
oSaySubTot:lReadOnly 		:= .F.
oSaySubTot:Align 			:= 0
oSaySubTot:lVisibleControl	:= .T.
oSaySubTot:lWordWrap 	  	:= .F.
oSaySubTot:lTransparent 	:= .F.
oSaySubTot:oFont 			:= oFontBold
oSaySubTot:nClrText 		:= CLR_BLUE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Total Em Atraso"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayTotAtr:= TSAY():Create(oDlgCon)
oSayTotAtr:cName			:= "oSayTotAtr"
oSayTotAtr:cCaption 		:= STR0036 //"Total em Atraso:"
oSayTotAtr:nLeft 			:= 205
oSayTotAtr:nTop 			:= 380
oSayTotAtr:nWidth 	   		:= 100
oSayTotAtr:nHeight 			:= 15
oSayTotAtr:lShowHint 		:= .F.
oSayTotAtr:lReadOnly 		:= .F.
oSayTotAtr:Align 			:= 0
oSayTotAtr:lVisibleControl	:= .T.
oSayTotAtr:lWordWrap 	  	:= .F.
oSayTotAtr:lTransparent 	:= .F.
oSayTotAtr:oFont 			:= oFontBold
oSayTotAtr:nClrText 		:= CLR_BLUE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Total Em Atraso"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayTotAbr:= TSAY():Create(oDlgCon)
oSayTotAbr:cName			:= "oSayTotAbr"
oSayTotAbr:cCaption 		:= STR0037 //"Total em Aberto:"
oSayTotAbr:nLeft 			:= 415
oSayTotAbr:nTop 			:= 380
oSayTotAbr:nWidth 	   		:= 100
oSayTotAbr:nHeight 			:= 15
oSayTotAbr:lShowHint 		:= .F.
oSayTotAbr:lReadOnly 		:= .F.
oSayTotAbr:Align 			:= 0
oSayTotAbr:lVisibleControl	:= .T.
oSayTotAbr:lWordWrap 	  	:= .F.
oSayTotAbr:lTransparent 	:= .F.
oSayTotAbr:oFont 			:= oFontBold
oSayTotAbr:nClrText 		:= CLR_BLUE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Total Baixado" ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayTotBax:= TSAY():Create(oDlgCon)
oSayTotBax:cName			:= "oSayTotBax"
oSayTotBax:cCaption 		:= STR0038 //"Total Baixado:"
oSayTotBax:nLeft 			:= 615
oSayTotBax:nTop 			:= 380
oSayTotBax:nWidth 	   		:= 100
oSayTotBax:nHeight 			:= 15
oSayTotBax:lShowHint 		:= .F.
oSayTotBax:lReadOnly 		:= .F.
oSayTotBax:Align 			:= 0
oSayTotBax:lVisibleControl	:= .T.
oSayTotBax:lWordWrap 	  	:= .F.
oSayTotBax:lTransparent 	:= .F.
oSayTotBax:oFont 			:= oFontBold
oSayTotBax:nClrText 		:= CLR_BLUE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Valor Total"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrTot:= TSAY():Create(oDlgCon)
oSayVlrTot:cName			:= "oSaySubTot"
oSayVlrTot:cCaption 		:= FnPosTot(1,cCod)
oSayVlrTot:nLeft 			:= 100
oSayVlrTot:nTop 			:= 380
oSayVlrTot:nWidth 	   		:= 100
oSayVlrTot:nHeight 			:= 15
oSayVlrTot:lShowHint 		:= .F.
oSayVlrTot:lReadOnly 		:= .F.
oSayVlrTot:Align 			:= 0
oSayVlrTot:lVisibleControl	:= .T.
oSayVlrTot:lWordWrap 	  	:= .F.
oSayVlrTot:lTransparent 	:= .F.
oSayVlrTot:oFont 			:= oFontBold

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Valor Em Atraso"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrAtr:= TSAY():Create(oDlgCon)
oSayVlrAtr:cName			:= "oSayTotAtr"
oSayVlrAtr:cCaption 		:= FnPosTot(2,cCod)
oSayVlrAtr:nLeft 			:= 305
oSayVlrAtr:nTop 			:= 380
oSayVlrAtr:nWidth 	   		:= 100
oSayVlrAtr:nHeight 			:= 15
oSayVlrAtr:lShowHint 		:= .F.
oSayVlrAtr:lReadOnly 		:= .F.
oSayVlrAtr:Align 			:= 0
oSayVlrAtr:lVisibleControl	:= .T.
oSayVlrAtr:lWordWrap 	  	:= .F.
oSayVlrAtr:lTransparent 	:= .F.
oSayVlrAtr:oFont 			:= oFontBold

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Valor Em Atraso"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrAbr:= TSAY():Create(oDlgCon)
oSayVlrAbr:cName			:= "oSayTotAbr"
oSayVlrAbr:cCaption 		:= FnPosTot(3,cCod)
oSayVlrAbr:nLeft 			:= 515
oSayVlrAbr:nTop 			:= 380
oSayVlrAbr:nWidth 	   		:= 100
oSayVlrAbr:nHeight 			:= 15
oSayVlrAbr:lShowHint 		:= .F.
oSayVlrAbr:lReadOnly 		:= .F.
oSayVlrAbr:Align 			:= 0
oSayVlrAbr:lVisibleControl	:= .T.
oSayVlrAbr:lWordWrap 	  	:= .F.
oSayVlrAbr:lTransparent 	:= .F.
oSayVlrAbr:oFont 			:= oFontBold

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Valor Baixado"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrBax:= TSAY():Create(oDlgCon)
oSayVlrBax:cName			:= "oSayTotBax"
oSayVlrBax:cCaption 		:= FnPosTot(4,cCod)
oSayVlrBax:nLeft 			:= 710
oSayVlrBax:nTop 			:= 380
oSayVlrBax:nWidth 	   		:= 100
oSayVlrBax:nHeight 			:= 15
oSayVlrBax:lShowHint 		:= .F.
oSayVlrBax:lReadOnly 		:= .F.
oSayVlrBax:Align 			:= 0
oSayVlrBax:lVisibleControl	:= .T.
oSayVlrBax:lWordWrap 	  	:= .F.
oSayVlrBax:lTransparent 	:= .F.
oSayVlrBax:oFont 			:= oFontBold

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a tela com os objetos graficos que a compoeณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgCon:Activate()
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnPosHead บAutor  ณCesar A. Bianchi    บ Data ณ  31/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega o aHeader (Campos que serao exibidos na getDados.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se InPosHead 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FnPosHead()
Local aArea	     := GetArea()
Local aRet       := {}
Local aCampos    := {"E1_PREFIXO","E1_NUM","E1_PARCELA","E1_TIPO","E1_VENCTO","E1_VALOR","E1_SALDO","E1_DESCONT","E1_MULTA","E1_JUROS"}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona no SX3ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('SX3')
SX3->(dbSetOrder(1))
SX3->(MsSeek("SE1"))

While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == 'SE1'
	If aScan(aCampos,alltrim(SX3->X3_CAMPO)) > 0 .and. cNivel >= SX3->X3_NIVEL /*.and. X3USO(SX3->X3_USADO)*/
		aAdd( aRet,{ iif(alltrim(SX3->X3_CAMPO)=='E1_SALDO',"Vlr. Pago",TRIM(X3Titulo())),;
				SX3->X3_CAMPO	,;
				SX3->X3_PICTURE	,;
				SX3->X3_TAMANHO	,;
				SX3->X3_DECIMAL	,;
				SX3->X3_VALID 	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				SX3->X3_F3		,;
				SX3->X3_CONTEXT	,;
				SX3->X3_CBOX	,;
				SX3->X3_RELACAO	,;
				".T."			,;
				SX3->X3_VISUAL	,;
				SX3->X3_VLDUSER	,;
				SX3->X3_PICTVAR	})
	EndIf	
	SX3->(dbSkip())
EndDo
     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta as posicoes dos camposณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RestArea(aArea)
Return aRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnPosNLineบAutor  ณCesar A. Bianchi    บ Data ณ  31/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria Primeira linnha da aCols, starta as variaveis de mem e บฑฑ
ฑฑบ          ณalimenta as variaveis de posicao dos campos                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se InPosNLine 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FnPosNLine()
Local aRet   := {}
Local aArea  := getArea()
Local nI	 := 0
Local aCmpGet:= {}
            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria um linha do aLinhas em brancoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('SX3')
dbSelectArea('SE1')
aAdd(aRet, Array( Len(aHeadGet)+1 ) )
For nI := 1 To Len(aHeadGet)
	aRet[Len(aRet),nI] := CriaVar( Alltrim(aHeadGet[nI,2]))
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtribui .F. para a coluna que determina se alinha do aLinhas esta deletada ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aRet[Len(aRet)][Len(aHeadGet)+1] := .F. 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta as posicoes dos campos dentro da getณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(aHeadGet)
	aADD(aCmpGet,aHeadGet[nI,2])
Next nI

nPosPre := aScan(aCmpGet,'E1_PREFIXO')
nPosNum := aScan(aCmpGet,'E1_NUM')
nPosPar := aScan(aCmpGet,'E1_PARCELA')
nPosTip := aScan(aCmpGet,'E1_TIPO')
nPosVen := aScan(aCmpGet,'E1_VENCTO')
nPosVal := aScan(aCmpGet,'E1_VALOR')
nPosDes := aScan(aCmpGet,'E1_DESCONT')
nPosMul := aScan(aCmpGet,'E1_MULTA')
nPosSal := aScan(aCmpGet,'E1_SALDO')
nPosJur := aScan(aCmpGet,'E1_JUROS')

RestArea(aArea)
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnPosLoad บAutor  ณCesar A. Bianchi    บ Data ณ  31/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega a aCols                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se InPosLoad 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FnPosLoad(cCod)
Local aArea 	:= getArea()
Local aValores 	:= {}
Local cQuery 	:= ""

CursorWait()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os registros dentro da SE1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT SE1.E1_PREFIXO PREFIXO, SE1.E1_NUM NUMERO, SE1.E1_PARCELA PARCELA, SE1.E1_TIPO TIPO, SE1.E1_VENCTO VEN, SE1.E1_VALOR VALOR "
cQuery += " FROM " 
cQuery += retsqlname('SE1') + " SE1 "
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"

If ( lPesqAlu )
	cQuery += " AND SE1.E1_NUMRA = '" + cCod + "'"
Else
	cQuery += " AND SE1.E1_CLIENTE = '" + cCod + "'"
EndIf 
	
If ( lAtraso )
	cQuery += " AND SE1.E1_VENCTO <= '" + dtos(dDataBase) + "'"
	cQuery += " AND SE1.E1_STATUS = 'A' "
ElseIf lAberto
	cQuery += " AND SE1.E1_STATUS = 'A' "
ElseIf lBaixado
	cQuery += " AND SE1.E1_STATUS = 'B' "
EndIf 

cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY SE1.E1_VENCTO ASC, SE1.E1_NUM ASC, SE1.E1_PARCELA ASC "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona o resultado na aColsณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCols := {}
While TCQ->(!Eof())
    //Adiciona uma nova linha
	aAdd(aCols,Array( Len(aHeadGet)+1))

	//Calcula os valores atrav้s da Movimenta็ใo Bancaria  (SE5).
	aValores := aValorBaixa(TCQ->PREFIXO, TCQ->NUMERO, TCQ->PARCELA, TCQ->TIPO )   

	//Alimenta as colunas desta nova linha
	aCols[len(aCols),nPosPre] := TCQ->PREFIXO 
	aCols[len(aCols),nPosNum] := TCQ->NUMERO
	aCols[len(aCols),nPosPar] := TCQ->PARCELA
	aCols[len(aCols),nPosTip] := TCQ->TIPO
	aCols[len(aCols),nPosVen] := stod(TCQ->VEN)
	aCols[len(aCols),nPosVal] := TCQ->VALOR
	aCols[len(aCols),nPosSal] := aValores[1] //Valor Pago
	aCols[len(aCols),nPosDes] := aValores[2] //Desconto
	aCols[len(aCols),nPosMul] := aValores[3] //Multa 
	aCols[len(aCols),nPosJur] := aValores[4] //Juros 
	aCols[len(aCols),Len(aHeadGet)+1] := .F. //Linha nao deletada!
	
	//Proximo registro
	TCQ->(dbSkip())
EndDo
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza a getDados com a nova aColsณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetD:aCols := aClone(aCols)
oGetD:Refresh()
oGetD:oBrowse:Refresh()

CursorArrow()
RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnPosFil  บAutor  ณCesar A. Bianchi    บ Data ณ  31/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltra os titulos presentes na getDados de acordo com a op- บฑฑ
ฑฑบ          ณcao escolhida                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se InPosFil 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FnPosFil(nOpcx,cCod)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza o controle dos flagsณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Do Case
	Case nOpcx == 1
		lTodos 	:= .T.
		lAtraso := .F.
		lAberto	:= .F.
		lBaixado:= .F.
	Case nOpcx == 2
		lTodos 	:= .F.
		lAtraso := .T.
		lAberto	:= .F.
		lBaixado:= .F.
	Case nOpcx == 3
		lTodos 	:= .F.
		lAtraso := .F.
		lAberto	:= .T.
		lBaixado:= .F.
	Case nOpcx == 4
		lTodos 	:= .F.
		lAtraso := .F.
		lAberto	:= .F.
		lBaixado:= .T.
End Case

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza os objetos graficosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oChkBaixa:Refresh()
oChkAberto:Refresh()
oChkAtr:Refresh()
oChkTodos:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza a getDadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Processa( { || FnPosLoad(cCod),STR0004,STR0039,.T. })  //'Selecionando titulos...'

Return .T.
  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnPosTot  บAutor  ณCesar A. Bianchhi   บ Data ณ  01/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณContabiliza os valores totais de titulos em aberto, atraso, บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se InPosTot 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FnPosTot(nOpcx,cCod)
	Local aArea   		:= getArea()
	Local cQuery  		:= ""
	Local cRet 	  		:= ""
	Local aValores		:= {}	
	Local nValorTotal   := 0
	Local nDescTotal  	:= 0
	Local nMultaTotal   := 0
	Local nJurosTotal	:= 0 
	                  
	cQuery := " SELECT SE1.E1_PREFIXO PREFIXO, SE1.E1_NUM NUMERO, SE1.E1_PARCELA PARCELA, SE1.E1_TIPO TIPO, SE1.E1_VALOR VALOR, SE1.E1_DECRESC DECRESC, SE1.E1_ACRESC ACRESC "
	cQuery += " FROM " 	
	cQuery += retsqlname('SE1') + " SE1 "
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'" 
	
	If ( lPesqAlu )
		cQuery += " AND SE1.E1_NUMRA = '" + cCod + "'"
	Else
		cQuery += " AND SE1.E1_CLIENTE = '" + cCod + "'"
	EndIf
		
	If ( nOpcx == 2 )
		cQuery += " AND SE1.E1_VENCTO <= '" + dtos(dDataBase) + "'"
		cQuery += " AND SE1.E1_STATUS = 'A' "
	ElseIf nOpcx == 3
		cQuery += " AND SE1.E1_STATUS = 'A' "
	ElseIf nOpcx == 4
		cQuery += " AND SE1.E1_STATUS = 'B' "
	EndIf
	
	cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F. )
	
	While TCQ->(!Eof())
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCalcula os valores atrav้s da Movimenta็ใo Bancaria  (SE5).ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aValores := aValorBaixa(TCQ->PREFIXO, TCQ->NUMERO, TCQ->PARCELA, TCQ->TIPO )  
	      
		nValorTotal += TCQ->VALOR
		nDescTotal  += aValores[2] + TCQ->DECRESC    //Desconto
		nMultaTotal += aValores[3]                    //Multa
		nJurosTotal	+= aValores[4] + TCQ->ACRESC     //Juros
		
		TCQ->(dbSkip())
	EndDo 
	
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	cRet := STR0040 + alltrim(Transform( ( nValorTotal - nDescTotal ) + nMultaTotal + nJurosTotal ,"@E 999,999.99"))
	RestArea(aArea)
Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnPosEnd  บAutor  ณCesar A. Bianchi    บ Data ณ  31/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o CPF e endereco do Cliente/Aluno passado como paramบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se InPosEnd 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FnPosEnd(cCodPessoa,nOpcx)
Local aArea  		:= getArea()
Local cRet 	 		:= ""
Local cQuery 		:= ""
Local nAmbTOP		:= 0
Local nAmbCLASSIS   := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica a conexao com as bases do Rm e Protheusณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeta a conexao com a base RMณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	TCSetConn(nAmbCLASSIS)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณConsulta a PPESSOA, em busca do CPF e enderecoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nOpcx == 1
		cQuery := " SELECT RUA, NUMERO, COMPLEMENTO, BAIRRO, CIDADE, ESTADO FROM PPESSOA "
	elseif nOpcx == 2	
		cQuery := " SELECT CPF FROM PPESSOA "
	endif
	cQuery += " WHERE CODIGO = '" + cCodPessoa + "'"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F. )
	
	if nOpcx == 1
		cRet := alltrim(TCQ->RUA) + ", " +  alltrim(TCQ->NUMERO)+ " - " + alltrim(TCQ->BAIRRO) + " - " + alltrim(TCQ->CIDADE) + " " + alltrim(TCQ->ESTADO)
	elseif nOpcx == 2
		cRet := alltrim(TCQ->CPF)
	endif	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeta a conexao com a base Protheusณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	TCSetConn(nAmbTOP)
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFinaliza a conexao com a base RMณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	TCUNLINK(nAmbCLASSIS)	
endif

RestArea(aArea)
Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnPosRes  บAutor  ณCesar A. Bianchi    บ Data ณ  01/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o Codigo + Nome do Responsavel Financeiro do Ra pas-บฑฑ
ฑฑบ          ณsado como parametro                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se InPosRes 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FnPosRes(cNumRa)
Local aArea  := getArea()	
Local cQuery := ""
Local cRet 	 := ""
Local cCodRes:= ""
Local nAmbTOP		:= 0                    
Local nAmbCLASSIS   := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica a conexao com as bases do Rm e Protheusณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeta a conexao com a base RMณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	TCSetConn(nAmbCLASSIS)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca o codigo do resp ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := " SELECT SAL.CODCFO CODIGO FROM SALUNO SAL "
	cQuery += " WHERE SAL.RA = '" + cNumRa + "' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F. )
	cCodRes := alltrim(TCQ->CODIGO)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeta a conexao com a base Protheusณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	TCSetConn(nAmbTOP)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca o nome do resp ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := " SELECT SA1.A1_NOME NOME FROM " + retsqlname('SA1') + " SA1 "
	cQuery += " WHERE SA1.A1_FILIAL = '" + xFilial('SA1') + "'"
	cQuery += " 	AND	SA1.A1_COD = '" + cCodRes + "'"
	cQuery += " 	AND SA1.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F. )
	cRet := cCodRes + " - " + alltrim(TCQ->NOME)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	                               	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFinaliza a conexao com a base RMณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	TCUNLINK(nAmbCLASSIS)
endif

RestArea(aArea)
Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFnFechaTRBบAutor  ณCesar A. Bianchi    บ Data ณ  30/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFecha a area de trabalho TRB e exclui arquivos temporarios  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se FechaTRB 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FnFechaTRB()

iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
Iif(File(cIndTRB1 + OrdBagExt())    ,FErase(cIndTRB1 + OrdBagExt()     ) ,Nil)   
Iif(File(cIndTRB2 + OrdBagExt())    ,FErase(cIndTRB2 + OrdBagExt()     ) ,Nil)  

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSx  บAutor  ณCesar A. Bianchi    บ Data ณ  30/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza o ajuste do dicionario de dados.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net                          ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AjustaSx()
Local aRegs := {}
Local i		:= 0
Local j     := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria as perguntas do SX1 - INPOSFIN1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !SX1->(dbSeek(cPerg1))
	aAdd(aRegs,{cPerg1, "01","Consultar por:","Ver","Ask for", "mv_ch1"   , "N",1,0,0,"C","","mv_par1","Aluno","Estudiante","Student","","","Resp. Financeiro","Resp Financiero","Financial Resp","","","","","","","","","","","","","","","","","" ,""}) //"Consultar Por?"
	dbSelectArea("SX1")
	SX1->(dbSetOrder(1))
	For i:=1 to Len(aRegs)
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		SX1->(MsUnlock())
	Next  
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria as perguntas do SX1 - INPOSFIN1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aRegs:={}
If !SX1->(dbSeek("INPFI2"))
	aAdd(aRegs,{"INPFI2", "01","Imp. Tํtulos:","Cuenta","Bill", "mv_ch2", "N",1,0,0,"C","","mv_par1","Todos","Todo","All","","","Em Atraso","Retraso","Delay","","","Em Aberto","El Abierto","Open","","","Baixados","Absuelto","Acquitted","","","","","","","" ,""}) //"Consultar Por?"
	dbSelectArea("SX1")
	SX1->(dbSetOrder(1))
	For i:=1 to Len(aRegs)
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		SX1->(MsUnlock())
	Next  
Endif

Return