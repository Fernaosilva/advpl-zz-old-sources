#Include "vldbase.CH"
#Include "PROTHEUS.CH"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Vldbase   ³ Autor ³ Simone Mie  Sato       ³ Data ³ 31.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida base de dados => CT2                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldBase()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MICROSIGA                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION VldBase()
             	
Local aCampos		:= {{"FILIAL","C",Len(CriaVar("CT2_FILIAL")),0},;
						 {"DDATA","D",8,0},;			
						 {"LOTE","C",6,0},;
						 {"SUBLOTE","C",3,0},;				 		 
						 {"DOC","C",6,0},;
						 {"LINHA","C",LEN(CT2->CT2_LINHA),0},;						 //3
 						 {"TPSALD","C",1,0},;						 
  						 {"EMPORI","C",2,0},;						 
  						 {"FILORI","C",2,0},;						   						 
						 {"MOEDA","C",02,0},;
						 {"SEQHIS","C",03,0},;
 						 {"SEQLAN","C",LEN(CT2->CT2_SEQLAN),0},;   //03
  						 {"DESCINC","C",70,0},;
 						 {"CT2RECNO","N",10,0}}
				 		 
Local aSays 		:= {}
Local aButtons		:= {}
Local cNomeArq      := ""
LOCAL nOpca    		:= 0

Private cCadastro 	:= STR0001  //"Valida Lancamentos Contabeis"

PRIVATE wnrel
PRIVATE cString   	:= "CT2"
PRIVATE cDesc1    	:= STR0002  //"Esta rotina ir  verificar os registros dos lancamentos 
PRIVATE cDesc2    	:= STR0003  //"contabeis"
PRIVATE cDesc3    	:= ""
PRIVATE titulo    	:= STR0004  //"Log Validacao dos Lancamentos Contabeis"
PRIVATE cCancel   	:= STR0006  //"***** CANCELADO PELO OPERADOR *****"
PRIVATE aReturn   	:= { STR0007, 1, STR0008, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE nomeprog  	:= "VLDBASE"
PRIVATE aLinha    	:= { },nLastKey := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do Cabecalho.                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                       					  //          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22  
                      					  //0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
PRIVATE cabec1    	:= STR0005// FILIAL   DATA      LOTE      SUBLOTE     DOCUMENTO    LINHA    TP SALDO    EMPORI   FILORI    MOEDA         SEQHIS      SEQLAN    DESCRICAO                                                        RECNO
PRIVATE cabec2    	:= " "

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

AADD(aSays, STR0009  )	// "  Este programa tem como objetivo validar a tabela de "
AADD(aSays, STR0010  )	// " lancamentos contabeis."

AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( CtbOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )
	
	If ( Select ( "cNomeArq" ) <> 0 )
		dbSelectArea ( "cNomeArq" )
		dbCloseArea ()
	Endif
	
	cNomeArq:=CriaTrab(aCampos)
	dbUseArea( .T.,, cNomeArq, "cNomeArq", NIL, .F. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqInd	:= CriaTrab(Nil, .F.)
	cChave   := "FILIAL+DTOS(DDATA)+LOTE+SUBLOTE+DOC+LINHA+TPSALD+EMPORI+FILORI+MOEDA"
	
	IndRegua("cNomeArq",cArqInd,cChave,,,OemToAnsi(STR0013))  //"Selecionando Registros..."
	
	dbSelectArea("cNomeArq")
	dbSetIndex(cArqInd+OrdBagExt())
	dbSetOrder(1)

	
	IF nOpca == 1
		Processa({|lEnd| VldBasProc()})
		dbSelectArea("CT2")								
	Endif
	CT2ImpRel()
	
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldBasProc³ Autor ³ Simone Mie Sato       ³ Data ³ 31.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifico as inconsistencias.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldBasProc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ VldBasProc                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION VldBasProc()

Local aSaveArea		:= GetArea()	
Local nTotReg		:= CT2->(RecCount())
Local nContador		:= 0
Local nTotal		:= 0 
Local cChaveAnt		:= ""
Local cDescInc		:= ""
Local cSeqhisAnt	:= ""
Local cSeqLanAnt	:= ""
Local lRet1			:= .T.
Local lRet2			:= .T.

//Verificar se existe lancamento contabil duplicado
dbSelectArea("CT2")
dbSetOrder(1)
dbGoTop()
MsSeek(xFilial("CT2"))

ProcRegua(nTotReg/100)

While !Eof() .And. CT2->CT2_FILIAL == xFilial("CT2")

	nContador++     
	If nContador == 100  
		nTotal	+= nContador
		IncProc(STR0015+Alltrim(Str(nTotal))+STR0016+Alltrim(Str(nTotReg))+STR0017)
		nContador	:= 0
	EndIf
	If CT2->CT2_DC <> '4'		
		If cChaveAnt == CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_TPSALD+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC)
			cDescInc	:= STR0011	//"Lancamento contabil Duplicado"		
			CT2GrvInc(cDescInc,.T.)		
			cDescInc	:= ""
			lRet1		:= .F.
		EndIf
	EndIf
	cChaveAnt	:= CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_TPSALD+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC)
	dbSelectArea("CT2")
	dbSkip()
End          

//Verificar os campos CT2_SEQHIS/CT2_SEQLAN
dbSelectArea("CT2")
DbSetOrder(10)
dbGoTop()
                             
cChaveAnt 	:= ""             
nContador	:= 0
nTotal		:= 0
ProcRegua(nTotReg/100)

While !Eof() .And. CT2->CT2_FILIAL == xFilial("CT2")

	nContador++
	If nContador == 100
		nTotal	+= nContador	
		IncProc(STR0015+Alltrim(Str(nTotal))+STR0016+Alltrim(Str(nTotReg))+STR0017)
		nContador	:= 0
	EndIf
	
	If CT2->CT2_DC <> "4" .And. CT2->CT2_SEQHIS <> '001'
		cDescInc	:= 	STR0012	//"Sequencia de historico preenchida incorretamente."
		CT2GrvInc(cDescInc,.T.)		
		cDescInc	:= ""     
		lRet2		:= .F.		
	EndIf                
    
	//Se for o mesmo documento, verificar os campos CT2_SEQHIS e CT2_SEQLAN
	If cChaveAnt == CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_TPSALD+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC)		
		If CT2->CT2_SEQLAN == cSeqLanAnt .And. CT2->CT2_SEQHIS == cSeqHisAnt
			cDescInc	:= 	STR0014	//"Sequencia de lancamento e sequencia de historico repetidas"
			CT2GrvInc(cDescInc,.T.)		
			cDescInc	:= ""	
			lRet2		:= .F.			
		EndIf	                                                                    
	EndIf
	
	dbSelectArea("CT2")  
	//A chave nao possui a linha	
	cChaveAnt	:= CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_TPSALD+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC)	
	cSeqLanAnt	:= CT2->CT2_SEQLAN
	cSeqHisAnt	:= CT2->CT2_SEQHIS	
	dbSkip()
End

If lRet1 .And. lRet2	//Se nao houve nenhuma inconsistencia
	cDescInc	:= 	STR0018	//"Nao houve inconsistencias."	
	CT2GrvInc(cDescInc,.F.)		
	cDescInc	:= ""			
EndIf

RestArea(aSaveArea)

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CT2GrvInc ³ Autor ³ Simone Mie Sato       ³ Data ³ 31.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava as Inconsistencias no Arq. de Trabalho.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CT2GrvInc(cConta,cCtaSup,cDescInc)			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                             			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ VLDBASE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Descricao da Inconsistencia			              ³±±
±±³          ³ ExpC2 = Se grava os dados do TMP   			              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                         

Static Function CT2GrvInc(cDescInc,lGrvDad)			
                                
Local aSaveArea	:= GetArea()	


dbSelectArea("cNomeArq")                  
Reclock("cNomeArq",.T.)	                  
If lGrvDad
	cNomeArq->FILIAL	:= xFilial("CT2")
	cNomearq->DDATA		:=	CT2->CT2_DATA
	cNomeArq->LOTE		:=	CT2->CT2_LOTE
	cNomeArq->SUBLOTE	:=	CT2->CT2_SBLOTE
	cNomeArq->DOC		:=	CT2->CT2_DOC
	cNomeArq->LINHA 	:=	CT2->CT2_LINHA
	cNomeArq->TPSALD	:=	CT2->CT2_TPSALD
	cNomeArq->EMPORI	:=	CT2->CT2_EMPORI
	cNomeArq->FILORI	:=  CT2->CT2_FILORI
	cNomeArq->MOEDA 	:=	CT2->CT2_MOEDLC
	cNomeArq->SEQHIS	:=	CT2->CT2_SEQHIS
	cNomeArq->SEQLAN	:=	CT2->CT2_SEQLAN
	cNomeArq->CT2RECNO	:=	CT2->(Recno())
EndIf                                      
cNomeArq->DESCINC	:= 	cDescInc
MsUnlock()


RestArea(aSaveArea)

Return	

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CT2ImpRel ³ Autor ³ Simone Mie Sato       ³ Data ³ 20.04.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprime o Relatorio Final.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ C170ImpRel()		  							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum        	  							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ctba170                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum        	  							              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                         

Function CT2ImpRel()			
                                
Local Tamanho		:="G"
PRIVATE aLinha		:= {}
PRIVATE nomeProg  := "VLDBASE"

li 		:= 80
m_pag		:= 1


wnrel	:= "VLDBASE"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,,@titulo,cDesc1,,,.F.,"",,Tamanho)

If nLastKey = 27
	Set Filter To
	Return
Endif


SetDefault(aReturn,cString)

If nLastKey = 27
	Set Filter To
	Return
Endif


RptStatus({|lEnd| VLDBSEImp(@lEnd,wnRel,cString,Titulo,Tamanho)})

Return



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VLDBSEImp ³Autor  ³ Simone Mie Sato       ³ Data ³ 31.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprime o Relatorio Final.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VLDBSEImp()       							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum            							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1   - A‡ao do Codeblock                                ³±±
±±³          ³ ExpCl   - T¡tulo do relat¢rio                              ³±±
±±³          ³ ExpC2   - Mensagem                                         ³±±
±±³          ³ ExpC3   - Titulo                                           ³±±
±±³          ³ ExpC4   - Tamanho do relatorio                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                         

Function VldBseImp(lEnd,wnRel,cString,Titulo,Tamanho)			
                    
Local Li := 80
	
dbSelectArea("cNomeArq")
dbGotop()
PRIVATE cabec1    	:= STR0005
SetRegua(RecCount())
While !Eof()	

	If Li > 55	
		Cabec(titulo,cabec1,cabec2,NomeProg,Tamanho)
		Li := 10
	Endif
	IncRegua()	 		 	
	@ Li,01  PSAY cNomeArq ->FILIAL
	@ Li,10  PSAY cNomeArq ->DDATA
	@ Li,20  PSAY cNomeArq ->LOTE               
	@ Li,30  PSAY cNomeArq ->SUBLOTE             	
	@ Li,42  PSAY cNomeArq ->DOC
	@ Li,55  PSAY cNomeArq ->LINHA			
	@ Li,68  PSAY cNomeArq ->TPSALD			
	@ Li,78  PSAY cNomeArq ->EMPORI
	@ Li,87  PSAY cNomeArq ->FILORI				
	@ Li,96  PSAY cNomeArq ->MOEDA 
	@ Li,111 PSAY cNomeArq ->SEQHIS
	@ Li,123 PSAY cNomeArq ->SEQLAN	
	@ Li,131 PSAY cNomeArq ->DESCINC
	@ Li,214 PSAY cNomeArq ->CT2RECNO	
	Li += 1	
	dbSkip()
End          
	
If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
EndIf

MS_FLUSH()       

Return
