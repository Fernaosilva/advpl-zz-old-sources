/* Define Comandos */
#DEFINE DIRXML "\XML\INBOX\"

#xcommand DEFAULT <uVar1> := <uVal1> ;
      [, <uVarN> := <uValN> ] => ;
    <uVar1> := If( <uVar1> == nil, <uVal1>, <uVar1> ) ;;
   [ <uVarN> := If( <uVarN> == nil, <uValN>, <uVarN> ); ]

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³XMLIMP    ºAutor  ³Microsiga           º Data ³  12/18/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a Importacao de Arquivos Xml                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function XmlImp()
Local oTreeXml := NIL
Local aTreeXml := {}
Local aCposXml := {}
Local oXML     := NIL
Local aArquivo := Directory(DIRXML+"NEOENVNFS.XML")
Local aCposEnch:= {}


AAdd(aCposXml, { "XML_TIPO"     , {|| "1" } } )
AAdd(aCposXml, { "XML_CONTEUD"  , {|| Space(10) } } )
AAdd(aCposXml, { "XML_REALNAME" , {|| Space(40) } } )
AAdd(aCposXml, { "XML_TEXT"     , {|| Space(40) } } )

DEFINE MSDIALOG oDlg TITLE FunDesc() FROM 0,0 TO 410,635 PIXEL VBX

oTreeXml := DbTree():New(012, 001, (oDlg:nHeight/2) - 12, (oDlg:nWidth*(3/16)), oDlg,,,.T.,)
oTreeXml:bChange := {|| XmlTreeChange(@aTreeXml,oTreeXml:GetCargo())}
oXML     := XMLFile(  DIRXML + aArquivo[1][1] , , , .F. ) 

// Carrega XML no Tree
XmlToTree(oTreeXml,oXML,,@aTreeXml,aCposXml)


M->XML_TIPO     := ""
M->XML_CONTEUDO := ""
M->XML_REALNAME := ""
M->XML_TEXT  := ""
/*
Aadd(<aField>,{<cTitle>,<cField>,<cType>,<nSize>,<nDecimal>,<cPicture>,<{uValid}>,; 
<.lObrigat.>,<nLevel>,<cInitPad>,<cF3>,<{uWhen}>,<.lVisual.>,<.lChave.>,<cBox>,; 
        <nFolder>,<.lNAltera.>,<cPictVar>})
*/
AAdd(aCposEnch,{'Tipo'     ,'XML_TIPO'    ,'C',1 ,0,'@! '   , {|| },.F.,0,'"1"'      ,'',{|| AlwaysTrue()},.F.,.F.,'1=Arquivo;2=Campo',,.F.,})
AAdd(aCposEnch,{'Conteudo' ,'XML_CONTEUDO','C',10,0,'@! '   , {|| },.F.,0,'Space(10)','',{|| AlwaysTrue()},.F.,.F.,'',,.F.,})
AAdd(aCposEnch,{'Seção'    ,'XML_REALNAME','C',40,0,'@S30! ', {|| },.T.,0,''         ,'',{|| AlwaysTrue()},.F.,.F.,'',,.F.,})
AAdd(aCposEnch,{'Exemplo'  ,'XML_TEXT'    ,'C',40,0,'@S30! ', {|| },.F.,0,''         ,'',{|| AlwaysTrue()},.F.,.F.,'',,.F.,})

lRefresh := .T.
oEnch03:= MSMGet():New(,,4,,,,,{12,(oTreeXml:nLeft+oTreeXml:nWidth)/2,(oDlg:nHeight/2) - 12,((oTreeXml:nLeft+oTreeXml:nWidth)/2)+(oDlg:nWidth*(5/16))},,,,,,oDlg,,,.T.,,,.T.,AClone(aCposEnch),,)

EVAL(oTreeXml:bChange)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| oDlg:End() },{|| oDlg:End()},,)  CENTERED


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³XmlToTree ºAutor  ³Microsiga           º Data ³  12/18/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega Dados de um Arquivo Xml em um Tree                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function XmlToTree(oTree,oXml,cCargoPai,aDetail,aCposXml)
Local nI        := 0
Local nX        := 0
Local nPosFilho := 0
Local aXml      := ClassDataArr(oXml)
Local cMyCargo  := ""
Local cMyDesc	:= ""
Local aProp     := Array(Len(aCposXml))
Local bProp     := {|| NIL }
Local nProp     := 0

DEFAULT cCargoPai := ""
DEFAULT aDetail   := {}

cCargoPai := AllTrim(cCargoPai)

For nI := 1 To Len(aXml)
	If ValType(aXml[nI][2]) == "O"
		cMyDesc := aXml[nI][1]+Space(200)
		cMyCargo := Left(cCargoPai + IIf(Empty(cCargoPai),"",":") + cMyDesc + Space(255),255)

		oTree:AddTree(cMyDesc,.T.,,,,,cMyCargo)
			XmlToTree(oTree,aXml[nI][2],cMyCargo,@aDetail,aCposXml)
		oTree:EndTree()

	ElseIf ValType(aXml[nI][2]) == "A"
		For nX := Len(aXml[nI][2]) To Len(aXml[nI][2])
			cMyDesc := aXml[nI][1]+ "[" + AllTrim(Str(nX)) + "]" + Space(200)
			cMyCargo := Left(cCargoPai + IIf(Empty(cCargoPai),"",":") + cMyDesc + Space(255),255)
			oTree:AddTree(cMyDesc,.T.,,,,,cMyCargo)
				XmlToTree(oTree,aXml[nI][2][nX],cMyCargo,@aDetail,aCposXml)
			oTree:EndTree()

		Next nX
	Else
		cMyDesc := aXml[nI][1]+Space(200)
		cMyCargo := Left(cCargoPai + IIf(Empty(cCargoPai),"",":") + cMyDesc + Space(255),255)
	EndIf
    nProp := AScan(aCposXml, {|x,y|  x[1] == "XML_" + Upper(AllTrim(aXml[nI][1]))  } )
    If nProp > 0
    	bProp := &("{ |oXml| oXml:" + aXml[nI][1] + "}" )
    	aProp[nProp] := Eval(bProp,oXml)
    EndIf

Next nI
AEval(aProp,{|x,y| If(x==NIL,aProp[y]:=Eval(aCposXml[y][2]), ) })
AAdd(aDetail,{cCargoPai,cMyCargo,aProp})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³XmlTreeChaºAutor  ³Microsiga           º Data ³  12/18/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Controla a navegacao pelo tree, atualizando os dados do    º±±
±±º          ³ do arquivo XML                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function XmlTreeChange(aTreeXml,cChave)
Local nPos := AScan(aTreeXml,{|x,y| AllTrim(x[1])==AllTrim(cChave) })
If nPos = 0
	oEnch03:Hide()
	Return
EndIf

M->XML_TIPO     := aTreeXml[nPos][3][1]
M->XML_CONTEUDO := aTreeXml[nPos][3][2]
M->XML_REALNAME := aTreeXml[nPos][3][3]
M->XML_TEXT     := aTreeXml[nPos][3][4]

oEnch03:Refresh()
oEnch03:Show()

Return