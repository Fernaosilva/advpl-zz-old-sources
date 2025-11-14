/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³          ³   Irina Sanches Pires         ³ Data ³ 26/01/043³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Emissao do ANEXO III conforme convenio 54/02               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico PDV Brasil                                      ³±±
±±³Especifico³ Template Combustiveis DCP                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"
#include "TOPCONN.CH"

Template Function TDCFR003() 
Local I:=0, J:=0
Private cDesc1	   := "Este programa tem como objetivo imprimir o ANEXO III conforme legislacao para empresas que comercializam produtos derivados de petroleo"
Private titulo	   := "Relatorios Convenio 54/02"
imprime			   := .T.
aRegs			   := {}
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private limite     := 132
Private tamanho    := "M"
Private nomeprog   := "TDCFR003" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 15
Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := PadR("ANXIII",Len(SX1->X1_GRUPO))
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private nPag       := 1
Private nLin       := 80     
Private li         := 0
Private wnrel      := "ANXIII" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "LDI"
Private mv_tpemp, mv_nome, mv_cpf, mv_rg, mv_ufrg, mv_cargo, mv_fone
Private _cTpop	  := AllTrim(GetMV("MV_X_TPOP"))
Private _cClasFor := AllTrim(GetMV("MV_X_CTFOR"))
Private _cProduto := _cData := _cEstado := _cProdp := _cGrupo := _cGrupori := ""
Private _BaseOri, _nIcmDev , _nPerc := 1
Private aTpEmp    := {"","","",""}

CHKTEMPLATE("DCLFIS")
                        
//---- DELETE PERGUNTA CFR003 ----      
DbSelectArea("SX1")
SX1->(DbSetOrder(1))   

If SX1->(DbSeek("CFR003"))
	Do while Alltrim(SX1->X1_GRUPO) == "CFR003"
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		MsUnLock()
		SX1->(DBSKIP())
	Enddo
EndIf

                        
//---- DELETE PERGUNTA ANEXIII----      
DbSelectArea("SX1")
SX1->(DbSetOrder(1))   

If SX1->(DbSeek("ANEXIII"))
	Do while Alltrim(SX1->X1_GRUPO) == "ANEXIII"
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		MsUnLock()
		SX1->(DBSKIP())
	Enddo
EndIf

//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//						"ANXIII"	  						Ù±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±

/*-----------------------"mv_par01"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o Mês para gerar")
Aadd( aHelpPor, " o relatório Anexo III ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "01","Mês:","Mês:","Mês:",;
	"mv_ch1","C",2,0,0,"G","Pertence('01/02/03/04/05/06/07/08/09/10/11/12')","","","","mv_par01","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa)

/*-----------------------"mv_par02"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o Ano para gerar")
Aadd( aHelpPor, " o relatório Anexo III ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "02","Ano:","Ano:","Ano:",;
	"mv_ch2","C",4,0,0,"G",,"","","","mv_par02","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa)    
	
/*-----------------------"mv_par03"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Recolhe através GNRE")       
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "03","Recolhe através GNRE:","Recolhe através GNRE:","Recolhe através GNRE:",;
	"mv_ch3","C",01,0,0,"C",,"","","","mv_par03","Sim","Sim","Sim","",;
	"Nao","Nao","Nao","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa)  
	
	
/*-----------------------"mv_par04"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Não Considera Classificação Tributária ")       
Aadd( aHelpPor, " -  vinculada ao produto. ")   
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "04","Não Considera Clas. Trib:","Não Considera Clas. Trib:","Não Considera Clas. Trib:",;
	"mv_ch4","C",15,0,0,"G",,"","","","mv_par04","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa) 	
	
/*-----------------------"mv_par05"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Cod.Fornecedor de Destino")       
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "05","Cod.Fornec.Dest:","Cod.Fornec.Dest:","Cod.Fornec.Dest:",;
	"mv_ch5","C",6,0,0,"G",,"SA2","","","mv_par05","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa)  			

/*-----------------------"mv_par06"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Cod. Loja de Destino")       
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "06","Lj.Fornece.Dest:","Lj.Fornece.Dest:","Lj.Fornece.Dest:",;
	"mv_ch6","C",2,0,0,"G",,"","","","mv_par06","","","","",;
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


if Pergunte(cPerg,.T.)
	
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
endif
Return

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

//Definicao das variaveis
Local _aLCab  := T_LOAnexo("C",3)
Local _aLQd1  := {}
Local _aLQd2  := {}
Local _aLQd3  := {}
Local _aLQd41 := {}
Local _aLQd42 := {}
Local _aLQd5  := {}
Local _aLRod  := T_LOAnexo("R")
Local _aDQd3  := {}
Local _aDQd5  := {}

Local _cPeriodo := mv_par02+mv_par01
Local _cPerAnt  := iif(mv_par01<>"01",mv_par02+StrZero(Val(mv_par01)-1,2),StrZero(Val(mv_par02)-1,4)+"12")
Local i, aCad, cOrdem, nPos, cCNPJ, _nFator, _aSldInic
Local _nCont:=0, K:=0, P:=0, J:=0, Q:=0, W:=0

Local cTabSX5 := "I7"
Local cTabela := "17"

//Matrizes para Armazenar Informações do Emitente
Local _aPropor  :={}  //Armazena a Proporcionalidade
Local _aTPropor :={} //Armazena a Proporcionalidade geral cfe o produto da venda
Local _aEst     :={} //Armazena os UF´s dos Clientes - Vendas
Local _aTRR     :={} //Armazena as vendas de TRR
Local _aProduto :={} //Armazena o Valor Unitario Medio do mes de cada produto + Qte de Entradas do Produto
Local _aQtdeSai :={} //Armazena o Valor das Saidas por UF+Produto 

Local cRefina      := Alltrim(GetNewPar("MV_REFINA",""))     // Informar se o fornecedor ou cliente é refinaria 

//Matrizes para Armazenar Informações dos Clientes do Emitente
Local _aQtdeSaiC  := {} //Armazena o Valor das Saidas por UF+Produto
Private aCols 	  := {} 
Private aHeader   := {}

LDZ->(dbSetOrder(1))
LDI->(dbSetOrder(1))
//                    1         2         3         4         5         6         7         8         9         0         1         2         3
//            123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789

aAdd(_aLQd2,'                                                     QUADRO 2 - DADOS DO DESTINATARIO DO RELATORIO')
aAdd(_aLQd2,'+------------------------------------------------------------------------------------------------------------------------------------------------------------------+')
aAdd(_aLQd2,'| CNPJ  | ##################################### |                                                                | INSCRICAO ESTADUAL | ########################## |')
aAdd(_aLQd2,'+-------+------+--------------------------------+----------------------------------------------------------------+--------------------+----------------------------+')
aAdd(_aLQd2,'| RAZAO SOCIAL | ################################################################################################################################################# |')
aAdd(_aLQd2,'+----------+---+-----------------------------------------------------------------------------------------------------------------------------------------+----+----+')
aAdd(_aLQd2,'| ENDERECO | ##########################################################################################################################################  | UF | ## |')
aAdd(_aLQd2,'+----------+---------------------------------------------------------------------------------------------------------------------------------------------+----+----+')

aAdd(_aLQd3,'                   QUADRO 3 - DADOS DO SUJEITO PASSIVO POR SUBSTITUICAO QUE TIVER ORIGINALMENTE RETIDO O IMPOSTO (FORNECEDOR)')
aAdd(_aLQd3,'+------------------------------------------------------------------------------------------------------------------------------------------------------------------+')
aAdd(_aLQd3,'| CNPJ  | ##################################### |                                                                | INSCRICAO ESTADUAL | ########################## |')
aAdd(_aLQd3,'+-------+------+--------------------------------+----------------------------------------------------------------+--------------------+----------------------------+')
aAdd(_aLQd3,'| RAZAO SOCIAL | ################################################################################################################################################# |')
aAdd(_aLQd3,'+----------+---+-----------------------------------------------------------------------------------------------------------------------------------------+----+----+')
aAdd(_aLQd3,'| ENDERECO | ##########################################################################################################################################  | UF | ## |')
aAdd(_aLQd3,'+----------+---------------------------------------------------------------------------------------------------------------------------------------------+----+----+')

aAdd(_aLQd41,'                                          QUADRO 4 - APURACAO DO IMPOSTO DAS OPERACOES REALIZADAS NO PERIODO')
aAdd(_aLQd41,'+-------------------------------------------------------------------------------------------------------------------------------------------------------------------+')
aAdd(_aLQd41,'|                                                         4.1  OPERACOES PROPRIAS                                                                                   |')
aAdd(_aLQd41,'|---------------------------+--------+-----------------------------------------+----------------------------------------+---------------------+---------------------|')
aAdd(_aLQd41,'| COMBUSTIVEL|  PRO-        |                   QUANTIDADES                    | ICMS COBRADO EM FAVOR DA UF DE ORIGEM  |                     |   ICMS DEVIDO A     |')
aAdd(_aLQd41,'|            |  PORCAO      |--------------------------------------------------|--------------+-----------------+-------|                     |   UF DE DESTINO     |')
aAdd(_aLQd41,'|            |              |       TOTAL    |     PROPOR.     |GAS/DIE. A     | VL.UNIT.     | BASE CAL.ST     | ALIQ. | ICMS COBRADO        |                     |')
aAdd(_aLQd41,'|---------------------------+----------------+-----------------+---------------+--------------+-----------------+-------+---------------------|---------------------|')
aAdd(_aLQd41,'| ########## |############# |################|#################|###############|############# |################ | ##### | ################### | ####################|')
aAdd(_aLQd41,'|---------------------------+----------------+-----------------+---------------+--------------+-----------------+-------+---------------------+---------------------|')
aAdd(_aLQd41,'| SOMA : ...............................................................................................................| ################### | ####################|')
aAdd(_aLQd41,'|-----------------------------------------------------------------------------------------------------------------------+---------------------+---------------------|')

aAdd(_aLQd42,'|                                   4.2 OPERACOES REALIZADAS POR CLIENTES DO EMITENTE                                            |')
aAdd(_aLQd42,'|-----------------+--------+------------------------------------+----------------------------------------------+-----------------|')
aAdd(_aLQd42,'| COMBUSTIVEL     | PRO-   |           QUANTIDADES              |     ICMS COBRADO EM FAVOR DA UF DE ORIGEM    | ICMS DEVIDO A   |')
aAdd(_aLQd42,'|                 | PORCAO |------------------------------------|----------------------------------------------| UF DE DESTINO   |')
aAdd(_aLQd42,'|                 |        |  TOTAL  | PROPORCIONAL | GAS/DIE. A| VL.UNIT.| BASE CAL.ST | ALIQ. | ICMS COBRADO |                 |')
aAdd(_aLQd42,'|-----------------+--------+---------+--------------+-----------+---------+-------------+-------+--------------+-----------------|')
aAdd(_aLQd42,'| ############### | ###### |######## | ############ | ########  |  #####  |#############| ##### |  ##########  | ##############  |')
aAdd(_aLQd42,'|-----------------+--------+---------+--------------+-----------+---------+-------------+-------+--------------+-----------------|')
aAdd(_aLQd42,'| SOMA : .......................................................................................|  ########### | ##############  |')                              
aAdd(_aLQd42,'|-----------------------------------------------------------------------------------------------------------------------+---------------------+---------------------|')
aAdd(_aLQd42,'| TOTAL DO PERIODO : ...................................................................................................| ####################| ####################|')

aAdd(_aLQd5,'                                      QUADRO 5 - RESULTADO DA APURACAO')
aAdd(_aLQd5,'+---------------------------------------------------------------------------------------------------------------------------------------------+---------------------+')
aAdd(_aLQd5,'| 5.1 - IMPOSTO COBRADO EM FAVOR DA UNIDADE FEDERADA DE ORIGEM                                                                                |  #################  |')
aAdd(_aLQd5,'| 5.2 - IMPOSTO DEVIDO EM FAVOR DA UNIDADE FEDERADA DE DESTINO                                                                                |  #################  |')
aAdd(_aLQd5,'| 5.3 - IMPOSTO A SER REPASSADO PARA A UNIDADE FEDERADA DE DESTINO                                                                            |  #################  |')
aAdd(_aLQd5,'| 5.4 - IMPOSTO A SER RESSARCIDO                                                                                                              |  #################  |')
aAdd(_aLQd5,'| 5.5 - IMPOSTO A SER COMPLEMENTADO                                                                                                           |  #################  |')
aAdd(_aLQd5,'| 5.6 - COMPLEMENTO RECOLHIDO ATRAVES DE GNRE A FAVOR DA UNIDADE FEDERADA DE DESTINO                                                          |  #################  |')
aAdd(_aLQd5,'| 5.7 - VALOR A SER COMPLEMENTADO (5.5. - 5.6 )                                                                                               |  #################  |')
aAdd(_aLQd5,'| 5.8 - VALOR A SER DEDUZIDO / REPASSADO PELA REFINARIA                                                                                       |  #################  |')
aAdd(_aLQd5,'| 5.9 - VALOR A SER PROVISIONADO PELA REFINARIA                                                                                               |  #################  |')

//
//Buscando o valor medio do mes corrente para Quadro 4.1
LDZ->(dbSetOrder(1))
LDZ->(dbSeek(xFilial("LDZ")+_cPeriodo))
do while LDZ->(!eof() .and. LDZ_FILIAL=xFilial("LDZ") .and. LDZ_ANOMES=_cPeriodo)

   	//nao considera o Grupo de Produtos
	SB1->(dbSeek(xFilial("SB1")+LDZ->LDZ_COD))
   	if SB1->B1_X_CT $ MV_PAR04 
		LDZ->(dbSkip())
		loop
	endif
	_cGrupo := SB1->B1_X_CT
	
	if 'MEDIA BASE-ST' $ LDZ->LDZ_CNPJ

		//Grava o Valor Medio
		nPos := aScan(_aProduto, {|x| x[1]=_cGrupo})
		if nPos = 0             //   1         2    3
			LDZ->(aAdd(_aProduto,{_cGrupo,LDZ_MEDIA,0}))
		endif            
    else    
   		//Quadro 3 - Dados do Sujeito Passivo
		nPos := aScan(_aDQd3, {|x| x[1]=LDZ->LDZ_CNPJ})
		if nPos = 0
			aAdd(_aDQd3,{LDZ->LDZ_CNPJ,LDZ->LDZ_UF})
			aAdd(aCols,{LDZ->LDZ_CNPJ,LDZ->LDZ_UF,0,.F.}) 
		endif
        
    endif

	LDZ->(dbSkip())
	loop
enddo

//Buscando o valor do Estoque Inicial por Fornecedor e Geral 
LDZ->(dbSetOrder(1))
LDZ->(dbSeek(xFilial("LDZ")+_cPerAnt))

do while LDZ->(!eof() .and. LDZ_FILIAL=xFilial("LDZ") .and. LDZ_ANOMES=_cPerAnt)
	if LDZ->LDZ_CNPJ <> 'MEDIA BASE-ST'
   
    	//nao considera o Grupo de Produtos
		SB1->(dbSeek(xFilial("SB1")+LDZ->LDZ_COD))
      	if SB1->B1_X_CT $ MV_PAR04 
			LDZ->(dbSkip())
			loop
		endif
		_cGrupo := SB1->B1_X_CT
		
		//Armazena o saldo inicial de cada fornecedor+produto para calculo da proporcao
		nPos := aScan(_aPropor, {|x| x[1]=LDZ->LDZ_CNPJ+_cGrupo})  
		if nPos == 0       //          1             2           3    
			LDZ->(aAdd(_aPropor,{LDZ_CNPJ+_cGrupo,LDZ_QTDEFI,_cGrupo}))  
		else
			_aPropor[nPos,2] += LDZ->LDZ_QTDEFI
		endif

		//Armazena o saldo inicial por produto - independente do fornecedor
		nPos := aScan(_aProduto,{|x| x[1]= _cGrupo})
		if nPos = 0
			LDZ->(aAdd(_aProduto,{_cGrupo,0,LDZ_QTDEFI}))
		else
			_aProduto[nPos,3] += LDZ->LDZ_QTDEFI                                               
		endif
	endif
	LDZ->(dbSkip())
enddo

//Montando o quadro 4.1, 4.2 e 5 com base na movimentacao do mes corrente.
LDI->(dbSeek(xFilial("LDI")+_cPeriodo))
do while LDI->(!eof() .and. LDI_FILIAL=xFilial("LDI") .and. LDI_ANOMES=_cPeriodo )
	
	if LDI->LDI_QTDE = 0
		LDI->(dbSkip())
		loop
	endif
	
   	//nao considera o Grupo de Produtos
	SB1->(dbSeek(xFilial("SB1")+LDI->LDI_COD))
   	if SB1->B1_X_CT $ MV_PAR04 
		LDI->(dbSkip())
		loop
	endif

	_cGrupo := SB1->B1_X_CT 
	SB1->(dbSeek(xFilial("SB1")+LDI->LDI_CODORI))                     
	_cGrupori := SB1->B1_X_CT 

	lGravei := .F. 
    dbSelectArea("LDI")
	if LDI->LDI_TPMOV == '1'	//entradas
		
		//nao considera nota fiscal de devolução/re-processamento
		if LDI->LDI_TPDORI == "C"
			LDI->(dbSkip())
			loop
		endif

		//Quadro 3 - Dados do Sujeito Passivo
		nPos := aScan(_aDQd3, {|x| x[1]=LDI->LDI_CNPJ})
		if nPos = 0
			aAdd(_aDQd3,{LDI->LDI_CNPJ,LDI->LDI_EST})
			aAdd(aCols,{LDI->LDI_CNPJ,LDI->LDI_EST,0,.F.}) 
		endif
		
		//Armazena o proporcional referente as compras de cada fornecedor+produto
		//para calculo da proporcao
		nPos := aScan(_aPropor, {|x| x[1]=LDI->LDI_CNPJ+_cGrupo})  
		if nPos = 0       //          1             2           3    
			LDI->(aAdd(_aPropor,{LDI_CNPJ+_cGrupo,LDI_QTDE,_cGrupori}))  //colocar a Data de Emissao   // LDI_CNPJ + B1_X_CT + Quantidade + B1_X_CT 
		else
			_aPropor[nPos,2] += LDI->LDI_QTDE
		endif
		
		//Armazena a qtde de compra por produto - independente do fornecedor
		nPos := aScan(_aProduto,{|x| x[1]= _cGrupo})
		if nPos = 0
			LDI->(aAdd(_aProduto,{_cGrupo,0,LDI_QTDE}))
		else
			_aProduto[nPos,3] += LDI->LDI_QTDE
		endif
		
	elseif LDI->LDI_TPMOV = '2'	//saidas
		
		if LDI->LDI_EST == SM0->M0_ESTENT
			LDI->(dbSkip())
			Loop
		enDif
		
		//nao considera nota fiscal de devolução/re-processamento
		if LDI->LDI_TPDEST == "F"
			LDI->(dbSkip())
			loop
		endif

		//nao considera nota fiscal de venda que foi devolvida
		if LDI->LDI_QTEDEV > 0
			LDI->(dbSkip())
			loop
		endif


		//Armazena o UF dos Destinatarios do Produto - só operações Interestaduais
		nPos := aScan(_aEst, {|x| x[1]= LDI->LDI_EST})
		if nPos = 0
			LDI->(aAdd(_aEst,{LDI_EST}))
		endif

		
		//Re-Grava o codigo do produto da venda
		for _nCont:= 1 to len(_aPropor)
			If substr(_aPropor[_nCont,1],15,3) == _cGrupo
				_aPropor[_nCont,3] := _cGrupori  //re-grava o grupo do produto de evnda
			EnDif
		next    
				
		//Armazena o UF dos Destinatarios +  Produto + Qtde de Saida
		_nIcmDev := (LDI->LDI_PMPFD * LDI->LDI_QTDEOR) * (LDI->LDI_ALIQD/100)

		nPos := aScan(_aQtdeSai, {|x| x[1]= LDI->LDI_EST+_cGrupori}) 
		if nPos = 0                    
			LDI->(aAdd(_aQtdeSai,{LDI_EST+_cGrupori,LDI_QTDEOR,_nIcmDev,LDI->LDI_ALIQO,LDI->LDI_PERC}))  //
		else
			_aQtdeSai[nPos,2] += LDI->LDI_TOTAL
			_aQtdeSai[nPos,3] += _nIcmDev
		endif
		
	elseif LDI->LDI_TPMOV = '3'	//perdas
		
		//_aDQd41[1,3]  -= LDI->LDI_QTDE
		
	elseif LDI->LDI_TPMOV = '4'	//ganhos
		
		//_aDQd41[1,2]  += LDI->LDI_QTDE
		
	elseif LDI->LDI_TPMOV = '9'	//Dados digitados manualmente - Clientes do Emitente
		
		if LDI->LDI_EST == SM0->M0_ESTENT
			LDI->(dbSkip())
			Loop
		enDif
		
		//Armazena o UF dos Destinatarios do Produto - só operações Interestaduais - Cliente TRR
		nPos := aScan(_aEst, {|x| x[1]= LDI->LDI_EST})
		if nPos = 0
			LDI->(aAdd(_aEst,{LDI_EST}))
		endif
		
		//Armazena o UF dos Destinatarios +  Produto + Qtde de Saida - do Cliente do Emitente
		_nIcmDev := (LDI->LDI_VLUNIT * LDI->LDI_QTDEOR) * (LDI->LDI_ALIQD/100)
		                              
		nPos := aScan(_aQtdeSaiC, {|x| x[1]= LDI->LDI_EST+_cGrupori})
		if nPos = 0
			LDI->(aAdd(_aQtdeSaiC,{LDI_EST+_cGrupori,LDI_TOTAL,_nIcmDev,LDI->LDI_ALIQO,LDI->LDI_PERC}))
		else
			_aQtdeSaiC[nPos,2] += LDI->LDI_QTDEOR
			_aQtdeSaiC[nPos,3] += _nIcmDev
		endif
	endif
	
	LDI->(dbSkip())
	
enddo

//Criando Matriz Proporcionalidade agrupando pelo codigo do produto da venda (produto acabado )
for _nCont := 1 to len(_aPropor)
	_cCodCNPJ := substr(_aPropor[_nCont,1],1,14)
	_cCod	  := substr(_aPropor[_nCont,1],15,3)
	_nQtde    := _aPropor[_nCont,2]
	_cCodOri  := _aPropor[_nCont,3]

	nPos := aScan(_aTPropor,{|x| x[1]= _cCodCNPJ+_cCodOri})
	if nPos = 0         //   1          2    3    4   5  
		aAdd(_aTPropor,{_cCodCNPJ+_cCodOri,_nQtde,0,0,_cCodOri})
	else                //1-cnpj+cod orig  na saida , 2-qtde compra, 3-proporcional,
						//4-vl.medio, 5-cod produto compra
		_aTPropor[nPos,2] += _nQtde
	endif
next

//Efetua o Calculo da proporcionalidade conforme as informacoes gravadas na Matriz _aTPropor
for i:= 1 to len(_aTPropor)
	//Busca a Qtde de Compras Geral do Produto + valor Unitario Medio
	for _nCont:= 1 to len(_aProduto)
		If _aProduto[_nCont,1] == _aTPropor[i,5]
			_aTPropor[i,4] := _aProduto[_nCont,2] 			  	  //valor unitario medio
			_aTPropor[i,3] := round(_aTPropor[i,2]/_aProduto[_nCont,3],4)  // proporcao de cada fornecedor
		EnDif
	next
next

//Transferindo as movimentacoes dos fornecedores com menos de 1% de participacao
LDZ->(dbSeek(xFilial("LDZ")+_cPeriodo))
while LDZ->(!eof() .and. LDZ_FILIAL=xFilial("LDZ") .and. LDZ_ANOMES=_cPeriodo)

	SB1->(dbSeek(xFilial("SB1")+LDZ->LDZ_COD))
   	//nao considera o Grupo de Produtos
   	if SB1->B1_X_CT $ MV_PAR04 
		LDZ->(dbSkip())
		loop
	endif
   
    _cProdp := SB1->B1_X_CT
	if 'MEDIA BASE-ST' $ LDZ->LDZ_CNPJ
		//Calculando a proporcionalidade e identificando o CNPJ com maior participacao
		nMaiorProp := 0 
		cCNPJmaior := "" 
		cCNPJmenor := "" 	
		for k:= 1 to len(_aTPropor)
			if _aTPropor[k,3] > nMaiorProp .and. substr(_aTPropor[k,1],15,3) == _cProdp
				nMaiorProp := _aTPropor[k,3]
				cCNPJmaior := substr(_aTPropor[k,1],1,14)
			endif
		next
	
		//Transferindo as movimentacoes dos fornecedores com menos de 1% de participacao
		for k:= 1 to len(_aTPropor)
			if _aTPropor[k,3] < 0.01  .and. substr(_aTPropor[k,1],15,3) == _cProdp
				cCNPJmenor := _aTPropor[k,1]
				//Atualizar a qtde do fornec de maior proporc. com o conteudo do de menor proporc.
				nPos := aScan(_aTPropor, {|x| x[1]=cCNPJmaior})
				_aTPropor[nPos,2] += _aTPropor[k,2]	 //qtde
				_aTPropor[nPos,3] += _aTPropor[k,3] //proporcao

				//Zerando o CNPJ com participacao menor que 1% para nao ser impresso
				_aTPropor[k,1] := space(14)
			endif
		next
    endif
    LDZ->(dbSkip())
End

//Colocando na ordem correta
_aEst  	  := aSort(_aEst,,,{|x,y| x[1] < y[1] })
_aDQd3 	  := aSort(_aDQd3,,,{|x,y| x[1] < y[1] })
_aTPropor := aSort(_aTPropor,,,{|x,y| x[1] < y[1] })

//Apresentação da Tela para Digitação do Valor do GNRE
if mv_par03 == 1

	aAdd(aHeader,{"CNPJ"   ,"AA4_CODCLI","@R 99.999.999/9999-99",14,0,.F.,,"C",})
	aAdd(aHeader,{"ESTADO" ,"AA4_CODCLI","@!",02,0,.F.,,"C",})
	aAdd(aHeader,{"Vl.GNRE","Valor"     ,"@E 999,999.99",10,2,".T.",,"N",,})

	@ 221,220 To 409,579 Dialog mkwdlg Title OemToAnsi("Valor do GNRE por Fornecedor")
	@ 6,12 To 68,170 MULTILINE Modify
	@ 76,145 BmpButton Type 1 Action CLOSE(MKWDLG)
	Activate Dialog mkwdlg centered

endif                                                     


//+-----------------------------------------------------------------------------+
//| Verificando se existe a tabela no LX5, senão, fazer a cópia do SX5 para LX5 |                                            |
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

//******************************************************************************//
//								INICIO DA IMPRESSAO								//
//******************************************************************************//

//primeira quebra por UF de Destino do Produto
for w:=1 to len(_aEst)
	nPag := 1
	cEst := _aEst[w,1]
	li 	 := 0
	
	//segunda quebra por Fornecedor
	for i:=1 to len(_aDQd3)
		
		nLin  	  := 0
		cCNPJ 	  := _aDQd3[i,1]
		nGNRE     := 0
		
		//variaveis de total
		_TIcmCob  := 0
		_TIcmDev  := 0
		_TGIcmCob := 0
		_TGIcmDev := 0
		
		ImpCab(_aLCab)
		
		aCad := GetAdvFVal("SA2",{"A2_NOME","A2_END","A2_MUN","A2_EST","A2_INSCR","A2_CEP","A2_X_CT","A2_CGC"},xFilial("SA2")+MV_PAR05+MV_PAR06,1)
		
		//imprimindo o quadro 2  
		FmtLin({},										 _aLQd2[01],,,@nLin)
		FmtLin({},				 						 _aLQd2[02],,,@nLin)
		FmtLin({Transf(aCad[8],"@R 99.999.999/9999-99"),;
				aCad[5]}, 					  	         _aLQd2[03],,,@nLin)
		FmtLin({},				 						 _aLQd2[04],,,@nLin)
		FmtLin({Alltrim(aCad[1])},					     _aLQd2[05],,,@nLin)
		FmtLin({},										 _aLQd2[06],,,@nLin)
		FmtLin({Alltrim(aCad[2])+" - "+Alltrim(aCad[3])+" - "+Alltrim(aCad[6]),;
				aCad[4]},								 _aLQd2[07],,,@nLin)
		FmtLin({},										 _aLQd2[08],,,@nLin)
	
		//aCad := GetAdvFVal("SA2",{"A2_NOME","A2_END","A2_MUN","A2_EST","A2_INSCR","A2_CEP","A2_X_CT"},xFilial("SA2")+cCNPJ,3)		
		If aCad[7]$cRefina
			aCad := GetAdvFVal("SA2",{"A2_NOME","A2_END","A2_MUN","A2_EST","A2_INSCR","A2_CEP","A2_X_CT","A2_CGC"},xFilial("SA2")+MV_PAR05+MV_PAR06,1)

			//imprimindo o quadro 3
			FmtLin({},										 _aLQd3[01],,,@nLin)
			FmtLin({},				 						 _aLQd3[02],,,@nLin)
			FmtLin({Transf(_aDQd3[i,1],"@R 99.999.999/9999-99"),;
			aCad[5]}, 					  	       			 _aLQd3[03],,,@nLin)
			FmtLin({},				 						 _aLQd3[04],,,@nLin)
			FmtLin({Alltrim(aCad[1])},					     _aLQd3[05],,,@nLin)
			FmtLin({},										 _aLQd3[06],,,@nLin)
			FmtLin({Alltrim(aCad[2])+" - "+Alltrim(aCad[3])+" - "+Alltrim(aCad[6]),;
			aCad[4]},						   				 _aLQd3[07],,,@nLin)
			FmtLin({},										 _aLQd3[08],,,@nLin)   
			
		endif
		
		//Imprimindo o quadro 4.1
		if Len(_aTPropor) > 0
			
			FmtLin({},				_aLQd41[01],,,@nLin)
			FmtLin({},				_aLQd41[02],,,@nLin)
			FmtLin({},				_aLQd41[03],,,@nLin)
			FmtLin({},				_aLQd41[04],,,@nLin)
			FmtLin({},				_aLQd41[05],,,@nLin)
			FmtLin({},				_aLQd41[06],,,@nLin)
			FmtLin({},				_aLQd41[07],,,@nLin)
			FmtLin({},				_aLQd41[08],,,@nLin)
			
			li := 39
			for j:=1 to len(_aTPropor)
				
				If  substr(_aTPropor[j,1],1,14) == cCNPJ
					
					aProd     := GetAdvFVal("LX5",{"LX5_DESCRI"},xFilial("LX5")+"17"+substr(_aTPropor[j,1],15,3),1)
					_cProduto := substr(_aTPropor[j,1],15,3)
					_nTotSai  := 0
					_aPGasA   := 0
					_BaseOri  := 0 
					_nIcmDev  := 0   
					_nPerc    := 1
					_aliquota := 0 
					
					//busca a qtde de saida para UF de Destino+Produto
					for p:= 1 to len(_aQtdeSai)
						if substr(_aQtdeSai[p,1],1,2) == cEst .and.	substr(_aQtdeSai[p,1],3,3) == substr(_aTPropor[j,1],15,3)
							_nTotSai  := _aQtdeSai[p,2]                                 
							_nIcmDev  := _aQtdeSai[p,3]*_aTPropor[j,3]
							_aliquota := _aQtdeSai[p,4]                                 
							_nPerc    := iif(_aQtdeSai[p,5]<1,_aQtdeSai[p,5],0)    
						EnDif
					next
					
					//qtde proporcional da Gasolina A = (Qtde Venda * Proporcional)* Percentual
					_aPGasA := (_nTotSai*_aTPropor[j,3])* _nPerc
					
					//Base do St de Origem 
					if _nPerc > 0   	//(qtde proporcional de gasolina A * vl.unit.medio)
						_BaseOri  := _aPGasA * _aTPropor[j,4]
					else                //(qtde de venda * proporcional )* vl.unit.medio
						_BaseOri  := (_nTotSai*_aTPropor[j,3])*_aTPropor[j,4]
					endif
                     
					FmtLin({substr(aProd[1],1,15),;
					Transf(_aTPropor[j,3]*100,"@E 9999.99999"),;  //Proporcao
					Transf(_nTotSai,"@E 99,999,999"),;        //Total de Saidas
					Transf(_nTotSai*_aTPropor[j,3],"@E 999,999,999"),;  //Proporcional de Saidas
					Transf(_aPGasA,"@E 99,999,999"),;				//Proporcional Gasolina A
					Transf(_aTPropor[j,4],"@E 999.99999"),;     	//Vl.Unitario
					Transf(_BaseOri ,"@E 99,999,999.99"),;			//Base St de Origem 
					Transf(_Aliquota,"@E 99.99"),;		   		//Aliquota
					Transf(_BaseOri*(_Aliquota/100),"@E 999,999,999.99"),;			//Icms Cobrado
					Transf(_nIcmDev,"@E 999,999,999.99")},  			_aLQd41[09],,,@nLin)  //Icms Devido
					FmtLin({},		   		  						_aLQd41[10],,,@nLin)
					
					li += 1
					
					_TIcmCob += _BaseOri * (_Aliquota/100)
					_TIcmDev += _nIcmDev
					
					_TGIcmCob += _BaseOri * (_Aliquota/100)
					_TGIcmDev += _nIcmDev
					
				endif
			next
			//impressao da linha de soma
			FmtLin({Transf(_TIcmCob,"@E 999,999,999.99"),;
			Transf(_TIcmDev,"@E 999,999,999.99")},  	_aLQd41[11],,,@nLin)
			FmtLin({},		   		  						_aLQd41[12],,,@nLin)
			li += 2
		else
			FmtLin({},				_aLQd41[01],,,@nLin)
			T_ISemMovAnexo()
			li += 8
		endif
		
		//Imprimindo o quadro 4.2
		if Len(_aQtdeSaiC) > 0
			
			If li >= 65
				ImpCab(_aLCab)
			Endif
			
			_TIcmCob  := 0
			_TIcmDev  := 0
	
			FmtLin({},				_aLQd42[01],,,@nLin)
			FmtLin({},				_aLQd42[02],,,@nLin)
			FmtLin({},				_aLQd42[03],,,@nLin)
			FmtLin({},				_aLQd42[04],,,@nLin)
			FmtLin({},				_aLQd42[05],,,@nLin)
			FmtLin({},				_aLQd42[06],,,@nLin)
			
			li += 6
			
			//se possuir saida tipo 9 - Vendas do cliente do emitente
			for j:=1 to len(_aQtdeSaiC)
				
				If  substr(_aTPropor[j,1],1,14) == cCNPJ
					
					aProd     := GetAdvFVal("LX5",{"LX5_DESCRI"},xFilial("LX5")+"17"+substr(_aTPropor[j,1],15,3),1)					
					_cProduto := substr(_aTPropor[j,1],15,3)
					_nTotSai  := 0
					_aPGasA   := 0
					_BaseOri  := 0 
					_nIcmDev  := 0   
					_nPerc    := 0
					_aliquota := 0 
					_nVlMedio := 0
					
					//busca a qtde de saida para UF de Destino+Produto
					for p:= 1 to len(_aQtdeSaiC)
						if substr(_aQtdeSaiC[p,1],1,2) == cEst .and. ;
							substr(_aQtdeSaiC[p,1],3,3) == substr(_aTPropor[j,1],15,3)
							_nTotSai  := _aQtdeSaiC[p,2]
							_nVlMedio := _aQtdeSaiC[p,4]/_aQtdeSaiC[p,2]
							_nIcmDev  := _aQtdeSaiC[p,3]*_aTPropor[j,3]
							_aliquota := _aQtdeSaiC[p,4]                                 
							_nPerc    := iif(_aQtdeSaiC[p,5]<1,_aQtdeSaiC[p,5],0)
						EnDif
					next
					
					If _nTotSai > 0
						//qtde proporcional da Gasolina A = (Qtde Venda * Proporcional)* Percentual
						_aPGasA := (_nTotSai*_aTPropor[j,3])* _nPerc
						
						//Calculo da Base do St de Origem
						if _nPerc > 0   	//(qtde proporcional de gasolina A * vl.unit.medio)
							_BaseOri  := _aPGasA * _nVlMedio
						else                //(qtde de venda * proporcional )* vl.unit.medio
							_BaseOri  := (_nTotSai*_aTPropor[j,3])*_nVlMedio
						endif

						FmtLin({substr(aProd[1],1,15),;
						Transf(_aTPropor[j,3]*100,"@E 999.99"),;  //Proporcao
						Transf(_nTotSai,"@E 9,999,999"),;        //Total de Saidas
						Transf(_nTotSai*_aTPropor[j,3],"@E 9,999,999"),;  //Proporcional de Saidas
						Transf(_aPGasA,"@E 9,999,999"),;				//Proporcional Gasolina A
						Transf(_nVlMedio,"@E 9.9999"),;     	//Vl.Unitario
						Transf(_Baseori ,"@E 99,999,999.99"),;	    //Base St de Origem
						Transf(_Aliquota,"@E 99.99"),;		   		//Aliquota
						Transf(_Baseori*(_Aliquota/100),"@E 9,999,999.99"),;			//Icms Cobrado
						Transf(_nIcmDev,"@E 999,999.99")},  			_aLQd42[07],,,@nLin)  //Icms Devido
						FmtLin({},		   		  							_aLQd42[08],,,@nLin)
						
						li += 1
						
						_TIcmCob += _BaseOri * (_Aliquota/100)
						_TIcmDev += _nIcmDev
						
						_TGIcmCob += _Baseori * (_Aliquota/100)
						_TGIcmDev += _nIcmDev
					EnDif
					
				endif
			next
			//impressao da linha de soma
			FmtLin({Transf(_TIcmCob,"@E 9,999,999.99"),;
			Transf(_TIcmDev,"@E 9,999,999.99")},  	_aLQd42[09],,,@nLin)
			li += 1
		else

			li += 8
		endif
		
		//imprimindo Total do periodo
		FmtLin({},			   							_aLQd42[10],,,@nLin)
		FmtLin({Transf(_TGIcmCob,"@E 999,999,999.99"),;
		Transf(_TGIcmDev,"@E 999,999,999.99")},  	_aLQd42[11],,,@nLin)
		FmtLin({},			   							_aLQd42[10],,,@nLin)
		li += 3
		
		//imprimindo Quadro 5

		//busca o valor do GNRE se o mesmo tiver sido digitado 
		if len(acols) > 0 
			for q:= 1 to len(acols)
				if acols[q,1] == cCNPJ
					nGNRE := aCols[q,3]
				endif
			next
		endif 	

		_Qd51 := _TGIcmCob //- iif((_TGIcmCob-_TGIcmDev) > 0,(_TGIcmCob-_TGIcmDev),0)
		_Qd52 := _TGIcmDev //- iif((_TGIcmDev-_TGIcmCob) > 0,(_TGIcmDev-_TGIcmCob),0)
		_Qd53 := iif(_Qd52 <= _Qd51, _Qd52, _Qd52 - (_Qd52 - _Qd51))
		_Qd54 := iif(_Qd51 > _Qd53,(_Qd51 - _Qd53),0)
		_Qd55 := iif(_Qd52 > _Qd53,(_Qd52 - _Qd53),0)
		_Qd56 := nGNRE
		_Qd57 := iif(nGNRE > 0,_Qd55 - nGNRE,0)
		_Qd58 := iif(aCad[7] $ _cClasFor,_Qd53,0)
		_Qd59 := iif(aTpEmp[3] == "X" .or. !aCad[7] $ _cClasFor,_Qd53,0)
		
		If li >= 65
			ImpCab(_aLCab)
		Endif
		
		FmtLin({},										 _aLQd5[01],,,@nLin)
		FmtLin({},				 						 _aLQd5[02],,,@nLin)
		FmtLin({Transf(_Qd51,"@E 999,999,999.99")},      _aLQd5[03],,,@nLin)
		FmtLin({Transf(_Qd52,"@E 999,999,999.99")},      _aLQd5[04],,,@nLin)
		FmtLin({Transf(_Qd53,"@E 999,999,999.99")},	 	 _aLQd5[05],,,@nLin)
		FmtLin({Transf(_Qd54,"@E 999,999,999.99")},	     _aLQd5[06],,,@nLin)
		FmtLin({Transf(_Qd55,"@E 999,999,999.99")},      _aLQd5[07],,,@nLin)
		FmtLin({Transf(_Qd56,"@E 999,999,999.99")},	     _aLQd5[08],,,@nLin)
		FmtLin({Transf(_Qd57,"@E 999,999,999.99")}, 	 _aLQd5[09],,,@nLin)
		FmtLin({Transf(_Qd58,"@E 999,999,999.99")},	     _aLQd5[10],,,@nLin)
		FmtLin({Transf(_Qd59,"@E 999,999,999.99")},	 	 _aLQd5[11],,,@nLin)
		FmtLin({},				 						 _aLQd5[02],,,@nLin)
		
	  //	li += 12
		
		If li >= 65
			ImpCab(_aLCab)
		Endif       

	Next     
Next
	li += 12
	If li >= 65
   		ImpCab(_aLCab)
		T_IRodAnexo(_aLRod)	
	Endif      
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

if mv_tpemp = 1	//TRR
	aTpEmp[1] := "X"
elseif mv_tpemp=2	//Distribuidora
	aTpEmp[2] := "X"
elseif mv_tpemp=3	//Importador
	aTpEmp[3] := "X"
else		//Outros
	aTpEmp[4] := "X"
endif
nLin := 0
FmtLin({},					    									_aLCab[01],,,@nLin)
FmtLin({},															_aLCab[02],,,@nLin)
FmtLin({},															_aLCab[03],,,@nLin)
FmtLin({T_NomeMes(Val(mv_par01)),;
mv_par02,;
cEst,;
Str(nPag++,2)},							  									_aLCab[04],,,@nLin)
FmtLin({},															_aLCab[05],,,@nLin)
FmtLin({},															_aLCab[06],,,@nLin)
FmtLin({},															_aLCab[07],,,@nLin)
FmtLin({aTpEmp[1],aTpEmp[2],aTpEmp[3],aTpEmp[4]},					_aLCab[08],,,@nLin)
FmtLin({},															_aLCab[09],,,@nLin)
FmtLin({Transf(SM0->M0_CGC,"@R 99.999.999/9999-99"),;
SM0->M0_INSC},											   			_aLCab[10],,,@nLin)
FmtLin({},															_aLCab[11],,,@nLin)
FmtLin({SM0->M0_NOMECOM},											_aLCab[12],,,@nLin)
FmtLin({},															_aLCab[13],,,@nLin)
FmtLin({AllTrim(SM0->M0_ENDENT)+" - "+AllTrim(SM0->M0_COMPENT)+" - "+AllTrim(SM0->M0_CIDENT),;
SM0->M0_ESTENT},										   			_aLCab[14],,,@nLin)
FmtLin({},															_aLCab[15],,,@nLin)
Return
