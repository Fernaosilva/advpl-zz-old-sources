#include "PROTHEUS.CH"
#include "FISR023.CH"
#INCLUDE "REPORT.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} FISR023
 
@author Erick G. Dias
@since 24/11/2013
@version 11.80

/*/
//-------------------------------------------------------------------
Function FISR023()

Local oReport    
Local lProcessa	:= .T.

If !SFT->(FieldPos("FT_CV139"))>0
	Alert(STR0017) //"Campo FT_CV139 não existe na base de dados, verificar atualização"
	lProcessa	:= .F.

ElseIF !TRepInUse()
	Alert(STR0018)//"A impressão em TREPORT deverá estar habilitada. Favor verificar o parâmetro MV_TREPORT."
	lProcessa	:= .F.
EndIF

If lProcessa
	oReport	:= ReportDef()
	oReport:PrintDialog()
	
Endif 
 
Return   

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
		
@return Nil
			
@author Erick Dias 
@since  24/11/2013
@version 11.80
/*/
//-------------------------------------------------------------------
Static Function ReportDef()

Local oReport
Local oRelat
Local oNomes
Local oBreak
 	
oReport := TReport():New("FISR023",STR0001,"FISR023", {|oReport| ReportPrint(oReport)},STR0001+" "+STR0002)
oReport:SetTotalInLine(.F.)
oReport:lHeaderVisible := .T.
oReport:SetLandscape() 

Ajustasx1()  
Pergunte("FISR023",.T.) 

oQuadro:=TRSection():New(oReport,STR0002,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/,,,,.T.)
oQuadro:SetHeaderSection(.T.)
oQuadro:SetHeaderPage(.T.)
oQuadro:SetHeaderBreak(.T.)
oQuadro:SetLeftMargin(20)

//Secao Relatorio
oRelat:=TRSection():New(oReport,STR0003,{"REL"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)

TRCell():New(oRelat,"RAZSOC"	,"REL",STR0003,/*cPicture*/			  ,50,/*lPixel*/,/*{|| code-block de impressao }*/) //"Razão Social"
TRCell():New(oRelat,"IE"   		,"REL",STR0004,/*cPicture*/			  ,TamSX3("A1_INSCR")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Inscrição Estadual"
TRCell():New(oRelat,"IF"		,"REL",STR0005+"  ","@R 99.999.999/9999-99",20,/*lPixel*/,/*{|| code-block de impressao }*/) //"Inscrição Federal"
TRCell():New(oRelat,"PER"		,"REL",STR0006,"@R 99/9999"			  ,08,/*lPixel*/,/*{|| code-block de impressao }*/) //"Período"
TRCell():New(oRelat,"NUMNF"		,"REL",STR0007,/*cPicture*/			  ,12,/*lPixel*/,/*{|| code-block de impressao }*/) //"Número Nota Fiscal"
TRCell():New(oRelat,"VALFAT" 	,"REL",STR0008,"@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor Faturado"
TRCell():New(oRelat,"BASEICMS"	,"REL",STR0009,"@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Base ICMS"
TRCell():New(oRelat,"VALORICMS"	,"REL",STR0010,"@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor ICMS"
If 1 == MV_PAR04
	TRCell():New(oRelat,"CHAVE"		,"REL",STR0011,/*cPicture*/			  ,50,/*lPixel*/,/*{|| code-block de impressao }*/) //"Chave Eletrônica"
EndIF
TRFunction():New(oRelat:Cell("VALFAT"),NIL,"SUM",,,,,.F.,.T.)
TRFunction():New(oRelat:Cell("BASEICMS"),NIL,"SUM",,,,,.F.,.T.)
TRFunction():New(oRelat:Cell("VALORICMS"),NIL,"SUM",,,,,.F.,.T.)
oRelat:SetHeaderBreak(.T.)                                                	
oReport:Section(1):SetHeaderPage(.T.)

Return(oReport)

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint

@param 	oReport   	-> Objeto TREPORT		
		
@return Nil
			
@author Erick Dias 
@since  24/11/2013
@version 11.80
/*/
//-------------------------------------------------------------------
Static Function ReportPrint(oReport)

Local oQuadro		:= oReport:Section(1)
Local oRelat		:= oReport:Section(2)
Local oTFont 		:= TFont():New('Arial',,11,,.T.)

SelRelR023(mv_par01,mv_par02,mv_par03,mv_par04)

oQuadro:Init()
                           	
oReport:Say(300,820,STR0001,oTFont)
oReport:Say(350,1100,STR0002,oTFont)
oReport:Say(410,20,STR0012+ SM0->M0_NOMECOM,oTFont)
oReport:Say(460,20,STR0013+Transform(SM0->M0_CGC,"@R 99.999.999./9999-99"),oTFont)
oReport:Say(410,2020,STR0014+ MesExtenso(Substr(mv_par01,1,2))+ Substr(mv_par01,3,5),oTFont)
oReport:Say(460,2020,STR0015+ Iif(MV_PAR03 == "**","Todos",MV_PAR03 ),oTFont)
oQuadro:Finish()
oReport:SkipLine(10)           
   
oRelat:Print()

REL->(DbCloseArea())
FErase(cArqRel+GetDBExtension())
FErase(cArqRel+IndexExt())

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Ajustasx1
	
		
@return Nil
			
@author Erick Dias 
@since  24/11/2013
@version 11.80
/*/
//-------------------------------------------------------------------
Static Function Ajustasx1() 

Local aHelpPor 	:= {}
Local aHelpEng	:= {}
Local aHelpSpa 	:= {}
Local cAlias	:= Alias()

Aadd(aHelpPor,"Informe o período para realizar a 		")
Aadd(aHelpPor,"emissão do Relatorio. Formato MM/AAAA    ")
Aadd(aHelpPor,"                                        ") 

aHelpSpa:=aHelpEng:=aHelpPor

PutSx1("FISR023","01","Período","Período","Período","mv_ch1","C",07,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}
//
Aadd(aHelpPor,"Informe 1-Sim para selecionar filiais.  ")
Aadd(aHelpPor,"                                        ") 
Aadd(aHelpPor,"                                        ") 

aHelpSpa:=aHelpEng:=aHelpPor 

PutSx1("FISR023","02","Seleciona Filial","Seleciona Filial","Seleciona Filial","mv_ch2","C",1,0,0,"C","","","","","mv_par02", "1-Sim", "1-Sim",  "1-Sim", "","2-Não", "2-Não", "2-Não","", "", "", "", "", "","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

Aadd(aHelpPor,"Informe a Unidade Federativa que será")
Aadd(aHelpPor,"considerada na emissão do relatório")
Aadd(aHelpPor,"Para todas Ufs informe '**'."     )

aHelpEng	:=	aHelpSpa	:=	aHelpPor
PutSx1("FISR023", "03", "UF", "UF", "UF","mv_ch3", "C", 2, 0, 0,"G", 'R023UF()',"12","","","mv_par03", "", "",  "", "","", "", "o","", "", "", "", "", "","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}
Aadd(aHelpPor,"Informe 1-Sim para mprimir a chave "       )
Aadd(aHelpPor,"da Nota Fiscal Eletrônica.		")
Aadd(aHelpPor,"                               "  )

aHelpEng	:=	aHelpSpa	:=	aHelpPor
PutSx1("FISR023", "04", "Imprime Chave NFe", "Imprime Chave NFe", "Imprime Chave NFe","mv_ch4", "C", 1, 0, 0,"C", "","","","","mv_par04", "1-Sim", "1-Sim",  "1-Sim", "","2-Não", "2-Não", "2-Não","", "", "", "", "", "","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSX1Help("P.FISR02304.",aHelpPor,aHelpPor,aHelpPor,.T.)
 
If (SX1->(DbSeek(Padr("FISR023" ,LEN(X1_GRUPO))+"01")))
	RecLock("SX1",.F.)
		SX1->X1_PICTURE	:= "99/9999"
	MsUnLock()
EndIf
  
 
dbSelectArea(cAlias)

Return(.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} SelRelR023
	
@param 	cPeríodo   	-> Objeto TREPORT
		cSelFil 	-> Indica se irá selecionar mais de uma filial
		cUf         -> UF que será processada
		cChave		-> INdica se irá processar coluna de chave eletronica
		
@return Nil
			
@author Erick Dias 
@since  24/11/2013
@version 11.80
/*/
//-------------------------------------------------------------------

Function SelRelR023(cPeríodo,cSelFil,cUf,cChave)
Local aCampos	:= {}   
Local aAreaSM0	:=	SM0->(GetArea ())  
Local aLisFil   :={}    
Local cFilDe	:= ""
Local cFilAte	:= ""
Local cAliasSFT	:= "SFT" 
Local cFiltro   :=  ""
Local nPos		:= {} 
Local nFilial   := 0  
Local lRet 		:= .F.
Local dDataDe	:=	CToD ("//") 
Local dDataAte	:=	CToD ("//")
Local bWhileSM0	:=	{||!SM0->(Eof ()) .And. ((!1 ==MV_PAR02 .And. cEmpAnt==SM0->M0_CODIGO .And. FWGETCODFILIAL<=cFilAte) .Or. (1 ==MV_PAR02 .And. Len(aLisFil)>0 .And. cEmpAnt==SM0->M0_CODIGO))}
   
dDataDe	:= sTod(Substr(mv_par01,4,4)+Substr(mv_par01,1,2)+"01")
dDataAte := LastDay(dDataDe)
aCampos:={{"RAZSOC"     	,"C", TamSX3("A1_NOME")[1],0},;
{"IE"     	 	,"C", TamSX3("A1_INSCR")[1],0},;
{"IF"     		,"C", 14,0},;
{"PER"      	,"C", 08,0},;
{"NUMNF"      	,"C", TamSX3("FT_NFISCAL")[1],2},;
{"VALFAT"     	,"N", 14,2},;
{"BASEICMS"     ,"N", 14,2},;
{"VALORICMS"    ,"N", 14,2},;
{"CHAVE"      	,"C", TamSX3("FT_CHVNFE")[1],0}}


cArqRel := CriaTrab(aCampos)
dbUseArea(.F.,, cArqRel, "REL", .F., .F. )

IndRegua("REL",cArqRel,"NUMNF+IE+IF+CHAVE")

//Fazer query ba SFT trazendo os valores das notas com campo

If 1 == mv_par02
	aLisFil  :=	MatFilCalc( .T. )
	If !Empty(aLisFil)
		cFilDe	:=	PadR("",FWGETTAMFILIAL)
		cFilAte	:=	Repl("Z",FWGETTAMFILIAL)
	Else
		MsgAlert(STR0016)	//"Nenhuma filial foi selecionada para o processamento. Será considerada a filial corrente."
		cFilDe			:=	cFilAnt
		cFilAte		:=	cFilAnt
	EndIf
Else
	cFilDe			:=	cFilAnt
	cFilAte			:=	cFilAnt
EndIF
 

DbSelectArea (cAliasSFT)
(cAliasSFT)->(DbSetOrder (1))

DbSelectArea ("SM0")
SM0->(DbGoTop ())
SM0->(DbSeek (cEmpAnt+cFilDe, .T.))	//Pego a filial mais proxima 

Do While Eval(bWhileSM0)
	cFilAnt := FWGETCODFILIAL
	
	If Len(aLisFil)>0 .And. cFilAnt <= cFilAte
       nFilial := Ascan(aLisFil,{|x|x[2]==cFilAnt})
	   If nFilial==0 .Or. !(aLisFil[nFilial,1])  //Filial não marcada, vai para proxima
			SM0->( dbSkip() ) 
			Loop
		EndIf
	Else
		If 1 == MV_PAR02  //Somente faz skip se a opção de selecionar filiais estiver como Sim.
			 SM0->(dbSkip())
			 Loop
		EndIf		
	EndIf   	
	
	#IFDEF TOP
	    If (TcSrvType ()<>"AS/400")
	    	cAliasSFT	:=	GetNextAlias()
	    	cFiltro 	:= "%"
	
	    	If MV_PAR03 <> "**"                                         
	    	
	    	
	    		cFiltro += " SFT.FT_ESTADO = '" +%Exp:(MV_PAR03)% +"' AND "    
	    	EndIF    	
	    	cFiltro += "%"
		    
	    	BeginSql Alias cAliasSFT
				
				COLUMN FT_ENTRADA AS DATE
				
				SELECT				
					SFT.FT_NFISCAL, SFT.FT_VALCONT, SFT.FT_BASEICM, SFT.FT_VALICM , SFT.FT_CHVNFE, SA1.A1_NOME, SA1.A1_INSCR, SA1.A1_CGC	
					
				FROM 
					%Table:SFT% SFT 
					INNER JOIN %Table:SA1% SA1 ON(SA1.A1_FILIAL=%xFilial:SA1%  AND SA1.A1_COD=SFT.FT_CLIEFOR AND SA1.A1_LOJA=SFT.FT_LOJA AND SA1.%NotDel%)	
				WHERE 					
					SFT.FT_FILIAL=%xFilial:SFT% AND
					SFT.FT_TIPOMOV = 'S' AND  
					SFT.FT_ENTRADA<=%Exp:DToS (dDataAte)% AND 	
					SFT.FT_ENTRADA<=%Exp:DToS (dDataAte)% AND
					SFT.FT_DTCANC = ' ' AND	  
					SFT.FT_TIPO <> 'B' AND	
					SFT.FT_TIPO <> 'D' AND
					SFT.FT_CV139 = '1' AND				
					%Exp:cFiltro%				
					SFT.%NotDel%			
			EndSql
		EndIF
	#ENDIF

	Do While !(cAliasSFT)->(Eof ())
		IF REL->(MsSeek ((cAliasSFT)->FT_NFISCAL+(cAliasSFT)->A1_INSCR+(cAliasSFT)->A1_CGC+Iif(MV_PAR04 == 1,(cAliasSFT)->FT_CHVNFE,"") ))
			Reclock("REL",.F.)
			REL->VALFAT		+= (cAliasSFT)->FT_VALCONT
			REL->BASEICMS	+= (cAliasSFT)->FT_BASEICM
			REL->VALORICMS	+= (cAliasSFT)->FT_VALICM 
		Else
			Reclock("REL",.T.)                  
			REL->RAZSOC		:= (cAliasSFT)->A1_NOME
			REL->IE			:= (cAliasSFT)->A1_INSCR
			REL->IF			:= (cAliasSFT)->A1_CGC
			REL->PER		:= MV_PAR01
			REL->NUMNF		:= (cAliasSFT)->FT_NFISCAL
			REL->VALFAT		:= (cAliasSFT)->FT_VALCONT
			REL->BASEICMS	:= (cAliasSFT)->FT_BASEICM
			REL->VALORICMS	:= (cAliasSFT)->FT_VALICM
			If 1 ==  MV_PAR04
				REL->CHAVE		:= (cAliasSFT)->FT_CHVNFE  				     
			EndiF
		EndIF		
		
		MsUnLock()
		
		(cAliasSFT)->(DbSkip ())			
	EndDo	

	SM0->(DbSkip ())	
EndDo
                            '

RestArea(aAreaSM0)
cFilAnt := FWGETCODFILIAL
Return()              

//-------------------------------------------------------------------
/*/{Protheus.doc} R023UF
		
@return Nil
			
@author Erick Dias 
@since  24/11/2013
@version 11.80
/*/
//-------------------------------------------------------------------
Function R023UF()
Local lRet	:= .F.

IF M->MV_PAR03 == "**" .or. ExistCpo("SX5","12"+M->MV_PAR03) 
	lRet	:= .T.
EndIF        

Return lRet