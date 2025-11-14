/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³          ³   Adalberto Moreno Batista    ³ Data ³06.05.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Emissao do ANEXO II conforme convenio 54/02                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico PDV Brasil                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Update    ³ Irina Sanches Pires                                        ³±±
±±³          ³ Normatizacao para o formato Template                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"

Template Function TDCFR002()

Local cDesc1	   := "Este programa tem como objetivo imprimir o ANEXO II conforme legislacao para empresas que comercializam produtos derivados de petroleo"
Local titulo	   := "Relatorios Convenio 54/02"
Local imprime	   := .T.
Local aRegs		   := {}     
Local I:=0, J:=0

Local cTabela   := "17"
Local cTabSX5   := "I7"

Private lEnd       := .F.
Private lAbortPrint:= .F.
Private limite     := 132
Private tamanho    := "M"
Private nomeprog   := "TDCFR002" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 15
Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := PadR("ANXII",Len(SX1->X1_GRUPO))
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private nPag       := 1 
Private nLin       := 75
Private wnrel      := "ANXII"
Private cString    := "LDI"
Private mv_tpemp, mv_nome, mv_cpf, mv_rg, mv_ufrg, mv_cargo, mv_fone

_cDestinacao    	 := ""  // 1-p/comercializacao , 2-p/transferencia, 3-p/consumidor

CHKTEMPLATE("DCLFIS")

//+-----------------------------------------------------------------------------+
//| Verificando se existe a tabela no LX5, senão, fazer a cópia do SX5 para LX5 |                                       
//+-----------------------------------------------------------------------------+

	If ! LX5->(DbSeek(xFilial() + cTabela))
		If SX5->(DbSeek(xFilial() + cTabSX5))
			Do While xFilial("LX5") + cTabSX5 == SX5->X5_FILIAL + SX5->X5_TABELA
			dbSelectArea("LX5")
			dbSetOrder(1)
				RecLock("LX5",.T.)
				LX5->LX5_FILIAL := SX5->X5_FILIAL
				LX5->LX5_TABELA := cTabela
				LX5->LX5_CHAVE  := SX5->X5_CHAVE
				LX5->LX5_DESCRI := SX5->X5_DESCRI
				LX5->LX5_DESCSP := SX5->X5_DESCSPA
				LX5->LX5_DESCEN := SX5->X5_DESCENG
				MsUnLock()			
				SX5->(DbSkip())                                              	
			EndDo
		Endif
	Endif
                            
//+-----------------------------------------------------------------------------+
//|  Especifico PDV Brasil	                                                    |
//+-----------------------------------------------------------------------------+

//---- DELETE PERGUNTA CPR002 ----      
DbSelectArea("SX1")
SX1->(DbSetOrder(1))   

If SX1->(DbSeek("CFR002"))
	Do while Alltrim(SX1->X1_GRUPO) == "CFR002"
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		MsUnLock()
		SX1->(DBSKIP())
	Enddo
EndIf
    
//---- DELETE PERGUNTA ANEXII ----      
DbSelectArea("SX1")
SX1->(DbSetOrder(1))   

If SX1->(DbSeek("ANEXII"))
	Do while Alltrim(SX1->X1_GRUPO) == "ANEXII"
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		MsUnLock()
		SX1->(DBSKIP())
	Enddo
EndIf

//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//						"ANXII"								Ù±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±

/*-----------------------"mv_par01"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o Mês para gerar")
Aadd( aHelpPor, " o relatório Anexo II ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "01","Mês:","Mês:","Mês:",;
	"mv_ch1","C",2,0,0,"G","Pertence('01/02/03/04/05/06/07/08/09/10/11/12')","","","","mv_par01","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa)

/*-----------------------"mv_par02"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o Ano para gerar")
Aadd( aHelpPor, " o relatório Anexo II ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "02","Ano:","Ano:","Ano:",;
	"mv_ch2","C",4,0,0,"G",,"","","","mv_par02","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa) 
	
/*-----------------------"mv_par03"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o produto:")       
Aadd( aHelpPor, " para geração do relatório Anexo II")
Aadd( aHelpPor, " ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "03","Produto:","Produto:","Produto:",;
	"mv_ch3","C",15,0,0,"G",,"SB1","","","mv_par03","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa) 
		
/*-----------------------"mv_par04"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o Grupo do Anexo (Chave)")       
Aadd( aHelpPor, " para geração do relatório Anexo II")
Aadd( aHelpPor, " ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "04","Grupo do Anexo:","Grupo do Anexo:","Grupo do Anexo:",;
	"mv_ch4","C",5,0,0,"G","ValidSX1mv(mv_par04)","","","","mv_par04","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa) 	

//Parametros de impressao
Pergunte("CFAIMP",.F.)
mv_tpemp	:= mv_par01
mv_nome		:= mv_par02
mv_cpf		:= mv_par03
mv_rg		:= mv_par04
mv_ufrg		:= mv_par05
mv_cargo	:= mv_par06
mv_fone		:= mv_par07

if !Pergunte(cPerg,.T.)
	return
endif

If !Empty(MV_PAR03) .and. !Empty(MV_PAR04)
	MsgAlert("Para geração deste relatório só é permitido preencher Produto ou Grupo do Anexo!")
	Pergunte(cPerg,.T.)
endif

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,"","",.F.,,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport() },Titulo)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ RunReport    ³                               ³      ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RunReport()

Local K:=0, I:=0, nA:=0
//Definicao das variaveis
_aLCab 		:= T_LOAnexo("C",2)
_aLQd2 		:= {}
_aLRod 		:= T_LOAnexo("R")
_aDQd2CR	:= {}	//Cabecalho e rodape
_aDQd2Det 	:= {}	//Detalhes 
_cEstado 	:= AllTrim(GetMV("MV_ESTADO"))
aCad		:= {}
_aSTB		:= {}
_aTotG		:= {0,0,0,0}
_aOper		:= {}   //Total de operacoes realizadas pelo destinatario
cAliasLDI	:= "LDI"
_cQuery		:= "" 
cListaAnx 	:= ""  
_cPeriodo 	:= MV_PAR02+MV_PAR01 
_cMV_Estado  := SuperGetMv("MV_ESTADO")	// Def. estado empresa     

_cAnexCoz	:= Alltrim(SuperGetMv("MV_ANECOZ",,""))  //Comercializacao junto a TRR e Revendedor
_cAnexCon	:= Alltrim(SuperGetMv("MV_ANECON",,""))  //Consumidor
_cCfoTran	:= Alltrim(SuperGetMv("MV_CFOTRAN",,"")) //Transferencia

 
_aPxChave 	:= IIf (!Empty(mv_par04),ListaIN(mv_par04),{}) // Filtra da função ListaIN - colhendo em um Array os Subprodutos de tal chave Oleo.


Private cEst, cCNPJ

//                    1         2         3         4         5         6         7         8         9         0         1         2         3
//           123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789
aAdd(_aLQd2,'                                                    RELACAO DAS OPERACOES REALIZADAS NO PERIODO')
aAdd(_aLQd2,'+------+--------------------+                                                           +--------------------+----------------------+')
aAdd(_aLQd2,'| CNPJ | ################## |                                                           | INSCRICAO ESTADUAL | #################### |')
aAdd(_aLQd2,'+------+-------+------------+-----------------------------------------------------------+--------------------+----------------------+')
aAdd(_aLQd2,'| RAZAO SOCIAL | ################################################################################################################## |')
aAdd(_aLQd2,'+----------+---+----------------------------------------------------------------------------------------------------------+----+----+')
aAdd(_aLQd2,'| ENDERECO | ############################################################################################################ | UF | ## |')
aAdd(_aLQd2,'+-------------+-----------+-------+------+----+-------+--------------+---------------+----------+--------------+-----+----+----+----+')
aAdd(_aLQd2,'|       NOTA FISCAL       | CFOP  |DESTI-|FRE-|PLACAS | QTDE DE      | QTDE DE       | VL.UNIT. |      BASE DE |ALIQ.| ICMS DEVIDO  |')
aAdd(_aLQd2,'|    NUMERO   |   DATA    |       |NACAO |TE  |VEICULO| COMBUS.      | GAS. A OU     | PARTIDA  |   CALCULO ST |ICMS |              |')
aAdd(_aLQd2,'|             |           |       |      |    |       |              | DIESEL A      |          |              |     |              |')
aAdd(_aLQd2,'+-------------+-----------+-------+------+----+-------+--------------+---------------+----------+--------------+-----+--------------+')
aAdd(_aLQd2,'| ########### | ########  | ##### |  #   | #  |#######|##############|###############|##########|############# | ##  |##############|')
aAdd(_aLQd2,'+-------------+-----------+-------+------+----+-------+--------------+---------------+----------+--------------+-----+--------------+')
aAdd(_aLQd2,'|#####################################################|##############|###############|##########|############# | ##  |##############|')
aAdd(_aLQd2,'+-----------------------------------------------------+--------------+---------------+----------+--------------+-----+--------------+')
//SUB-TOTAL
//(-)OPERAC.INTERESTAD.REALIZADAS PELO DESTINATARIO
//TOTAL DO DESTINATARIO
//TOTAL DAS OPERACOES REALIZADAS NO PERIODO
If Empty(cListaAnx)
	For nA := 1 To Len(_aPxChave)  
   		cListaAnx += "'"    
		cListaAnx += _aPxChave[nA]
   		cListaAnx += "'"    			
		IIf(nA <> Len(_aPxChave),cListaAnx += ",",)                           
	Next 
Else
   cListaAnx := "'"+MV_PAR03+"'"
Endif

Incproc("Gerando Anexo II ... ")

//Selecionando as informacoes para impressao do ANEXO II
 
_cQuery := "SELECT LDI_FILIAL, LDI_ANOMES, LDI_COD, LDI_DOC, LDI_CLIFOR, LDI_LOJA, LDI_EMISSA, LDI_TPMOV,LDI_CTORIG,"
_cQuery += " LDI_CNPJ, LDI_QTDE, LDI_BASEST, LDI_VLUNIT, LDI_VICMPP, LDI_PLACA, "
_cQuery += " LDI_VICMST, LDI_TPDORI, LDI_QTDEOR, LDI_PMPFD, LDI_ALIQD, LDI_EST, LDI_CFOP, LDI_TPDEST, "
_cQuery += " LDI_FRETE, LDI_QTEDEV, LDI_ITEM, LDI_PERC, LDI_CODORI, B1_COD, B1_TIPO, B1_X_CT   "
_cQuery += " FROM "+RetSQLName("LDI")+" LDI " 
_cQuery += " INNER JOIN "+RetSQLName("SB1")+" SB1 "
_cQuery += " ON (LDI.LDI_FILIAL = SB1.B1_FILIAL "
_cQuery += " AND LDI.LDI_COD = SB1.B1_COD " 
_cQuery += " AND SB1.D_E_L_E_T_ <> '*') " 
_cQuery += " WHERE LDI.LDI_ANOMES = '"+_cPeriodo+"' "
_cQuery += " AND LDI.LDI_EST <> '"+_cMV_Estado+"' " 
_cQuery += " AND LDI.LDI_COD IN ("+cListaAnx+")"  
_cQuery += " AND LDI.LDI_TPMOV <> '1' "
_cQuery += " AND LDI.LDI_TPMOV <> '9' "  				
_cQuery += " AND LDI.D_E_L_E_T_ <> '*'"
_cQuery += "ORDER BY "+SqlOrder(LDI->(IndexKey()))

cAliasLDI := GetNextAlias()
// Criando a tabela temporaria
_cQuery := ChangeQuery(_cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),cAliasLDI, .F., .T.)

Do while !(cAliasLDI)->(Eof())
  		
		_cDestinacao := "0"
		If alltrim((cAliasLDI)->LDI_CFOP) $ _cAnexCoz //Comercializcao junto a TRR e Revendedor
			_cDestinacao := "1"
		Else
			If alltrim((cAliasLDI)->LDI_CFOP) $ _cAnexCon //Consumidor
				_cDestinacao := "2"
			Else
				If alltrim((cAliasLDI)->LDI_CFOP) $ _cCfoTran //Transferencia
					_cDestinacao := "3"
				EndIf
			Endif
		EnDif
		
		SA1->(msSeek(xFilial("SA1")+(cAliasLDI)->(LDI_CLIFOR+LDI_LOJA)))
		
		aCad := GetAdvFVal("SA1",{"A1_INSCR","A1_NOME","A1_END","A1_MUN"},xFilial("SA1")+(cAliasLDI)->LDI_CNPJ,3)
		
		//Vetor de cabecalhos e rodapes
		nPos := aScan(_aDQd2CR,{|x| x[1]=(cAliasLDI)->LDI_CNPJ})
		if nPos = 0
			aAdd(_aDQd2CR, {(cAliasLDI)->LDI_CNPJ,;
			aCad[1],;
			aCad[2],;
			AllTrim(aCad[3])+" - "+AllTrim(aCad[4]),;
			(cAliasLDI)->LDI_EST,;
			0,;
			0,;
			0,;
			0,;
			0,;
			0})
		endif
		
		//Vetor de detalhes
		If _cDestinacao  == "1" //comercializacao
			nPos := aScan(_aDQd2Det,{|x| x[1]=(cAliasLDI)->LDI_CNPJ+(cAliasLDI)->LDI_DOC+(cAliasLDI)->LDI_ITEM})
			If nPos == 0
				aAdd(_aDQd2Det,{(cAliasLDI)->LDI_CNPJ+(cAliasLDI)->LDI_DOC+(cAliasLDI)->LDI_ITEM,;
				(cAliasLDI)->LDI_DOC,;  //NUMERO
				(cAliasLDI)->LDI_EMISSAO,; // DATA
				(cAliasLDI)->LDI_CFOP,;  // CFOP
				_cDestinacao,;  //DESTINACAO
				(cAliasLDI)->LDI_FRETE,;  //FRETE
				(cAliasLDI)->LDI_PLACA,;  //PLACA
				iif((cAliasLDI)->LDI_TPDORI=='C',(cAliasLDI)->LDI_QTDEOR*(-1),(cAliasLDI)->LDI_QTDEOR),; // QTDE COMBUS
				iif((cAliasLDI)->B1_TIPO=="MP",iif((cAliasLDI)->LDI_TPDORI=='C',(cAliasLDI)->LDI_QTDE*(-1),((cAliasLDI)->LDI_QTDEOR*(cAliasLDI)->LDI_PERC)),0),; // QTDE DE GASOL A
				(cAliasLDI)->LDI_PMPFD,;  // VL. UNIT PARTI
				iif((cAliasLDI)->LDI_TPDORI=='C',(cAliasLDI)->LDI_BASEST*(-1),(cAliasLDI)->LDI_PMPFD * (cAliasLDI)->LDI_QTDEOR),; //BASE DE CALCULO ST
				(cAliasLDI)->LDI_ALIQD,; // ALIQ ICMS
				iif((cAliasLDI)->LDI_TPDORI=='C',(cAliasLDI)->LDI_VICMST*(-1),((cAliasLDI)->LDI_PMPFD * (cAliasLDI)->LDI_QTDEOR) * ((cAliasLDI)->LDI_ALIQD/100))}) //ICMS DEVIDO
			EnDif
		ElseIf _cDestinacao == "2" // Consumidor
			nPos := aScan(_aDQd2Det,{|x| x[1]=(cAliasLDI)->LDI_CNPJ+(cAliasLDI)->LDI_DOC+(cAliasLDI)->LDI_ITEM})
			If nPos == 0
				aAdd(_aDQd2Det,{(cAliasLDI)->LDI_CNPJ+(cAliasLDI)->LDI_DOC+(cAliasLDI)->LDI_ITEM,;
				(cAliasLDI)->LDI_DOC,;
				(cAliasLDI)->LDI_EMISSAO,;
				(cAliasLDI)->LDI_CFOP,;
				_cDestinacao,;
				(cAliasLDI)->LDI_FRETE,;
				(cAliasLDI)->LDI_PLACA,;
				iif((cAliasLDI)->LDI_TPDORI=='C',(cAliasLDI)->LDI_QTDEOR*(-1),(cAliasLDI)->LDI_QTDEOR),;
   				iif((cAliasLDI)->B1_TIPO=="MP",iif((cAliasLDI)->LDI_TPDORI=='C',(cAliasLDI)->LDI_QTDE*(-1),((cAliasLDI)->LDI_QTDEOR*(cAliasLDI)->LDI_PERC)),0),;
				(cAliasLDI)->LDI_PMPFD,;  // VL. UNIT PARTI
				iif((cAliasLDI)->LDI_TPDORI=='C',(cAliasLDI)->LDI_BASEST*(-1),((cAliasLDI)->LDI_PMPFD*(cAliasLDI)->LDI_QTDEOR)),;
				(cAliasLDI)->LDI_ALIQD,;
				iif((cAliasLDI)->LDI_TPDORI=='C',(cAliasLDI)->LDI_VICMST*(-1),(((cAliasLDI)->LDI_PMPFD*(cAliasLDI)->LDI_QTDEOR)*((cAliasLDI)->LDI_ALIQD/100)))})
			EnDif
		ElseIf _cDestinacao == "3" // Transferencia
			nPos := aScan(_aDQd2Det,{|x| x[1]=(cAliasLDI)->LDI_CNPJ+(cAliasLDI)->LDI_DOC+(cAliasLDI)->LDI_ITEM})
			If nPos == 0
				aAdd(_aDQd2Det,{(cAliasLDI)->LDI_CNPJ+(cAliasLDI)->LDI_DOC+(cAliasLDI)->LDI_ITEM,;
				(cAliasLDI)->LDI_DOC,;
				(cAliasLDI)->LDI_EMISSAO,;
				(cAliasLDI)->LDI_CFOP,;
				_cDestinacao,;
				(cAliasLDI)->LDI_FRETE,;
				(cAliasLDI)->LDI_PLACA,;
				(cAliasLDI)->LDI_QTDEOR,;
				iif((cAliasLDI)->B1_TIPO=="MP",((cAliasLDI)->LDI_QTDEOR*(cAliasLDI)->LDI_PERC),0),;
				(cAliasLDI)->LDI_PMPFD,;  // VL. UNIT PARTI
				((cAliasLDI)->LDI_VLUNIT*(cAliasLDI)->LDI_QTDEOR),;
				(cAliasLDI)->LDI_ALIQD,;
				(((cAliasLDI)->LDI_VLUNIT*(cAliasLDI)->LDI_QTDEOR)*((cAliasLDI)->LDI_ALIQD/100))})
			Endif
		Endif
		
		//Operacoes interestaduais realizadas pelo destinatario
		if (cAliasLDI)->LDI_TPMOV = '9'
			nPos := aScan(_aDQd2CR,{|x| x[1]=(cAliasLDI)->LDI_CNPJ+(cAliasLDI)->LDI_DOC+(cAliasLDI)->LDI_ITEM})
			_aDQd2CR[nPos,6]  += (cAliasLDI)->LDI_QTDEOR
			_aDQd2CR[nPos,7]  += (cAliasLDI)->LDI_QTDEOR*(cAliasLDI)->LDI_PERC
			_aDQd2CR[nPos,8]  := (cAliasLDI)->LDI_PMPFD
			_aDQd2CR[nPos,9]  += round((cAliasLDI)->LDI_PMPFD * (cAliasLDI)->LDI_QTDE,2)
			_aDQd2CR[nPos,10] := (cAliasLDI)->LDI_ALIQD
			_aDQd2CR[nPos,11] += round(((cAliasLDI)->LDI_PMPFD * (cAliasLDI)->LDI_QTDE) * ((cAliasLDI)->LDI_ALIQD/100),2)
		endif
	dbSkip()
Enddo

//Ordenando o array cabecalho
_aDQd2CR := aSort(_aDQd2CR,,,{|x,y| x[5]+x[1] < y[5]+y[1] })
_aDQd2Det:= aSort(_aDQd2Det,,,{|x,y| x[1] < y[1] })

//SetRegua(RecCount())
//imprimindo o cabecalho
//Imprimindo o Quadro 2
if len(_aDQd2CR) >= 1  .And. len(_aDQd2Det) >=1
	cEst :="@@"
	
	for i:= 1 to Len(_aDQd2CR)
		
		if cEst<> _aDQd2CR[i,5]
			
			if cEst<>"@@"
				FmtLin({"TOTAL DAS OPERACOES REALIZADAS NO PERIODO",;
				Transf(_aTotG[1],"@E 999,999,999.99"),;
				Transf(_aTotG[2],"@E 999,999,999.99"),;
				"",;
				Transf(_aTotG[3],"@E 999,999,999.99"),;
				"",;
				Transf(_aTotG[4],"@E 999,999,999.99")},				_aLQd2[15],,,@nLin)
				FmtLin({},											_aLQd2[16],,,@nLin)
				
				If nLin > 62
					nLin 	:= 75
					nTPag	:= 1 			    //CalcTotalPagina()
					//Imprimindo o cabecalho
					ImpCab(_aLCab)
					FmtLin({},												_aLQd2[01],,,@nLin)
				Endif
				T_IRodAnexo(_aLRod)
			endif
			
			nLin 	:= 75
			nTPag	:= 1 			//CalcTotalPagina()
			_aTotG	:= {0,0,0,0}		//Total geral
			cEst 	:= _aDQd2CR[i,5]
			//Imprimindo o cabecalho
			ImpCab(_aLCab)
			FmtLin({},												_aLQd2[01],,,@nLin)
		endif
	
		cCNPJ	:= substr(_aDQd2CR[i,1],1,14)  
		nPos	:= aScan(_aDQd2Det,{|x| substr(x[1],1,14)=cCNPJ})                                                                           
		
		_aSTB	:={0,0,0,0}		//Subtotais                      ]
		if nPos>0                                                 
			
		FmtLin({},												_aLQd2[02],,,@nLin)
		FmtLin({Transf(_aDQd2CR[i,1],"@R 99.999.999/9999-99"),;
				_aDQd2CR[i,2]},									_aLQd2[03],,,@nLin)	//cnpj e inscricao estadual
		FmtLin({},												_aLQd2[04],,,@nLin)
		FmtLin({_aDQd2CR[i,3]},									_aLQd2[05],,,@nLin)	//razao social
		FmtLin({},												_aLQd2[06],,,@nLin)
		FmtLin({_aDQd2CR[i,4],;
				_aDQd2CR[i,5]},				  					_aLQd2[07],,,@nLin)	//endereco e estado
		FmtLin({},												_aLQd2[08],,,@nLin)
		FmtLin({},												_aLQd2[09],,,@nLin)
		FmtLin({},												_aLQd2[10],,,@nLin)
		FmtLin({},												_aLQd2[11],,,@nLin)
   		FmtLin({},												_aLQd2[12],,,@nLin)
		
			For k:=nPos to Len(_aDQd2Det)

				if substr(_aDQd2Det[k,1],1,14) <> cCNPJ
					exit
				endif

				//Imprimindo linha detalhe
				FmtLin({_aDQd2Det[k,2],;
				_aDQd2Det[k,3],;
				_aDqd2Det[k,4],;
				_aDqd2Det[k,5],;
				_aDqd2Det[k,6],;
				_aDqd2Det[k,7],;
				Transf(_aDQd2Det[k,8],"@E 999,999,999.99"),;
				Transf(_aDQd2Det[k,9],"@E 999,999,999.99"),;
				Transf(_aDQd2Det[k,10],"@E 9999.99999"),;
				Transf(_aDQd2Det[k,11],"@E 999,999,999.99"),;
				Transf(_aDQd2Det[k,12],"@E 999"),;
				Transf(_aDQd2Det[k,13],"@E 999,999,999.99")},_aLQd2[13],,,@nLin)
				FmtLin({},									_aLQd2[14],,,@nLin)
				
				//incremento dos totais e subtotais
				_aSTB[1] += _aDQd2Det[k,8]
				_aSTB[2] += _aDQd2Det[k,9]
				_aSTB[3] += _aDQd2Det[k,11]
				_aSTB[4] += _aDQd2Det[k,13]
				
				If nLin > 75
					nLin 	:= 75
					nTPag	:= 1 			    //CalcTotalPagina()
					//Imprimindo o cabecalho
					ImpCab(_aLCab)
					FmtLin({},				_aLQd2[01],,,@nLin)
				endif
			next
		endif
		
		If nPos > 0
			FmtLin({"SUB-TOTAL",;
			Transf(_aSTB[1],"@E 999,999,999.99"),;
			Transf(_aSTB[2],"@E 999,999,999.99"),;
			"",;
			Transf(_aSTB[3],"@E 999,999,999.99"),;
			"",;
			Transf(_aSTB[4],"@E 999,999,999.99")},	_aLQd2[15],,,@nLin)
			FmtLin({},								_aLQd2[16],,,@nLin)
			
			FmtLin({"(-)OPERAC.INTERESTAD.REALIZADAS PELO DESTINATARIO",;
			Transf(_aDQd2CR[i,6],"@E 999,999,999.99"),;
			Transf(_aDQd2CR[i,7],"@E 999,999,999.99"),;
			"",;
			Transf(_aDQd2CR[i,9],"@E 999,999,999.99"),;
			"",;
			Transf(_aDQd2CR[i,11],"@E 999,999,999.99")},	_aLQd2[15],,,@nLin)
			FmtLin({},									_aLQd2[16],,,@nLin)
			
			FmtLin({"TOTAL DO DESTINATARIO",;
			Transf(_aSTB[1]-_aDQd2CR[i,6],"@E 999,999,999.99"),;
			Transf(_aSTB[2]-_aDQd2CR[i,7],"@E 999,999,999.99"),;
			"",;
			Transf(_aSTB[3]-_aDQd2CR[i,9],"@E 999,999,999.99"),;
			"",;
			Transf(_aSTB[4]-_aDQd2CR[i,11],"@E 999,999,999.99")},_aLQd2[15],,,@nLin)
			FmtLin({},											_aLQd2[16],,,@nLin)
			
			_aTotG[1] += _aSTB[1]-_aDQd2CR[i,6]
			_aTotG[2] += _aSTB[2]-_aDQd2CR[i,7]
			_aTotG[3] += _aSTB[3]-_aDQd2CR[i,9]
			_aTotG[4] += _aSTB[4]-_aDQd2CR[i,11]
			
		Endif
		
		If nLin > 62
			nLin 	:= 75
			nTPag	:= 1 			    //CalcTotalPagina()
			//Imprimindo o cabecalho
			ImpCab(_aLCab)
			FmtLin({},				_aLQd2[01],,,@nLin)
			
		endif
		
	next

	
else
	ImpCab(_aLCab)
	FmtLin({},	_aLQd2[01],,,@nLin)
	T_ISemMovAnexo()
endif


If nLin > 62
	nLin 	:= 75 //80
	nTPag	:= 1  //CalcTotalPagina()
	//Imprimindo o cabecalho
	ImpCab(_aLCab)
	FmtLin({},												_aLQd2[01],,,@nLin)
Endif

T_IRodAnexo(_aLRod)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Device to Screen

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ ImpCab       ³                               ³      ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ImpCab(_aLCab)

Local aTpEmp := {"","","",""}

if mv_tpemp == 1  		//TRR
	aTpEmp[1] := "X"
elseif mv_tpemp == 2	//Distribuidora
	aTpEmp[2] := "X"
elseif mv_tpemp == 3	//Importador
	aTpEmp[3] := "X"
else					//Outros
	aTpEmp[4] := "X"
endif



nLin := 0
@ nLin,000 PSay AvalImp(Limite)
FmtLin({},															_aLCab[01],,,@nLin)
FmtLin({},															_aLCab[02],,,@nLin)
FmtLin({},															_aLCab[03],,,@nLin)
FmtLin({T_NomeMes(Val(mv_par01)),;
mv_par02,;
cEst,;
iif(!Empty(mv_par03),mv_par03,mv_par04),;
Str(nPag++,2)},									   		 			_aLCab[04],,,@nLin)
FmtLin({},															_aLCab[05],,,@nLin)
FmtLin({},															_aLCab[06],,,@nLin)
FmtLin({},															_aLCab[07],,,@nLin)
FmtLin({aTpEmp[1],aTpEmp[2],aTpEmp[3],aTpEmp[4]},					_aLCab[08],,,@nLin)
FmtLin({},															_aLCab[09],,,@nLin)
FmtLin({Transf(SM0->M0_CGC,"@R 99.999.999/9999-99"),;
SM0->M0_INSC},											 			_aLCab[10],,,@nLin)
FmtLin({},															_aLCab[11],,,@nLin)
FmtLin({SM0->M0_NOMECOM},											_aLCab[12],,,@nLin)
FmtLin({},															_aLCab[13],,,@nLin)
FmtLin({AllTrim(SM0->M0_ENDENT)+" - "+AllTrim(SM0->M0_COMPENT)+" - "+AllTrim(SM0->M0_CIDENT),;
SM0->M0_ESTENT},									   				_aLCab[14],,,@nLin)
FmtLin({},															_aLCab[15],,,@nLin)

Return()  


