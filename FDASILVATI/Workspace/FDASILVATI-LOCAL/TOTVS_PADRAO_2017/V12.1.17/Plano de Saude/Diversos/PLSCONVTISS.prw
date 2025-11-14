#Include "Protheus.Ch"
#include "FILEIO.CH"

#DEFINE _OPC_cGETFILE ( GETF_RETDIRECTORY + GETF_ONLYSERVER )

//+-------------------------------------+
/*/{Protheus.doc} PLSCONVTIS 
Tela da importação
@author  Lucas Nonato 
@version P11 
@since   13/06/2016
/*/
//+-------------------------------------+
Function PLSCONVTIS
Local oCombo, oDlg
Local cDirOri 	:= ""
Local cVerTiss	:= SuperGetMv("MV_TISSVER",.F.,"3.02.02") 
Local cDirDest	:= ""
Local lImporta	:= .T.
Local aItens		:= {'Não','Sim',}
Local cCombo		:= aItens[2]			
Local aTags		:= {{'Description','Termo,Grupo,Descrição do grupo'},;
					{'Code','Código,Codigo,Código do Termo,Terminologia,Código da Tabela'},;					
					{'DateStartValidity','Data de início de vigência','Data de inicio de vigencia'},;
					{'DateEndValidity','Data de fim de vigência'},;
					{'DateEndDeployment','Data de fim de implantação','Data de fim de implantacao'},;
					{'Manufacturer','Fabricante'},;
					{'ReferenceManufacturer','Referência no fabricante'},;					
					{'Presentation','Apresentação'},;
					{'Laboratory','Laboratório'},;
					{'Acronym','Sigla'},;
					{'tUSSCode','TUSS,Código TUSS,Codigo TUSS'},;
					{'groupCode','Código do grupo'},;
					{'DetailedDescription','Descrição Detalhada do Termo'},;
					{'shippingMethod','Forma de envio'}}
Private cRet	:= ''
//+--------------------------------------
//| Definição da janela e seus conteúdos
//+--------------------------------------
DEFINE MSDIALOG oDlg TITLE "Conversor de Tabelas de Dominio TISS" FROM 0,0 TO 250,450 OF oDlg PIXEL

//+------------------------
//| Campos da pasta Buscas
//+------------------------
@ 10, 10 SAY "Selecione o diretório com os arquivos a serem importados"   SIZE  200, 8 PIXEL OF oDlg
TGet():New( 20,10,{||cDirOri},oDlg,180,010, "@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cDirOri,,,, )
TButton():New( 19, 200, "...",oDlg,{|| cDirOri := cGetFile( "Selecione o Diretorio | " , OemToAnsi( "Selecione Diretorio" ) , 1 ,'\', .F., nOR( GETF_LOCALHARD, GETF_LOCALFLOPPY, GETF_RETDIRECTORY ),.T., .T. ) }, 13,13,,,.F.,.T.,.F.,,.F.,,,.F. )  

@ 40, 10 SAY "Versão da TISS"   SIZE  100, 8 PIXEL OF oDlg
TGet():New( 50,10,{|u|if(PCount()>0,cVerTiss:=u,cVerTiss)},oDlg,040,010, "@E 9.99.99",,,,,,,.T.,,,,,,,,,,'cVerTiss')

@ 70, 10 SAY "Diretório para gravação dos XMLs"   SIZE  200, 8 PIXEL OF oDlg
TGet():New( 80,10,{||cDirDest},oDlg,180,010, "@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,lImporta,.F.,,cDirDest,,,, )
TButton():New( 79, 200, "...",oDlg,{||cDirDest := cGetFile( "Selecione o Diretorio | " , OemToAnsi( "Selecione Diretorio" ) , 1 ,'\', .F., nOR( GETF_LOCALHARD, GETF_LOCALFLOPPY, GETF_RETDIRECTORY  ),.F., .F. )}, 13,13,,,.F.,.T.,.F.,,.F.,,,.F. )  

@ 40, 80 SAY "Deseja importar o XML gerado?"   SIZE  200, 8 PIXEL OF oDlg
//oCombo := tComboBox():New(50,80,{|u| if(PCount()>0,cCombo:=u,cCombo)},aItens,40,20,oDlg,,,,,,.T.,,,,,,,,,'cCombo') 
oCombo := TComboBox():New(50,80,{|u|if(PCount()>0,cCombo:=u,cCombo)},aItens,40,20,oDlg,,{||lImporta := IIF(cCombo == 'Sim',.T.,.F.)},,,,.T.,,,,,,,,,'cCombo')
//+--------------------
//| Botoes da MSDialog
//+--------------------
TButton():New( 100, 140, "Processar",oDlg, {||oDlg:End(),ProcConv(cDirOri,cVerTiss,cDirDest,lImporta,aTags)}, 35,16,,,.F.,.T.,.F.,,.F.,,,.F. )  
TButton():New( 100, 178, "Cancelar",oDlg,{||oDlg:End()}, 35,16,,,.F.,.T.,.F.,,.F.,,,.F. )  

ACTIVATE MSDIALOG oDlg CENTER
	
Return 

//+-------------------------------------+
/*/{Protheus.doc} ProcConv 
Processa a Conversão 
@author  Lucas Nonato 
@version P11 
@since   13/06/2016
/*/
//+-------------------------------------+

Function ProcConv(cDirOri,cVerTiss,cDirDest,lImporta,aTags)
Local lRet	
cInicio := Time() 
cFim	 := Time()
Private oProcess
If !lImporta .AND. Empty(cDirDest)  
	MsgAlert('Informe um local para gravação dos arquivos!')
EndIf
oProcess := MsNewProcess():New( { || ConvTiss(cDirOri,cVerTiss,cDirDest,lImporta,aTags) } , "Convertendo" , "Aguarde..." , .F. )
oProcess:Activate()
cFim	 := Time()
If lImporta
	PL443IMP('\tiss\')
Else
	MsgInfo('Os arquivos foram gerados em: ' + cDirDest)
EndIf

FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', 'Inicio : ' + cInicio , 0, 0, {})
FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', 'Fim Geração : ' + cFim , 0, 0, {})
FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', 'Fim Importação : ' + Time() , 0, 0, {})

Return 

//+-------------------------------------+
/*/{Protheus.doc} ConvTiss 
Função que converte o CSV para XML 
@author  Lucas Nonato 
@version P11 
@since   13/06/2016
/*/
//+-------------------------------------+

Function ConvTiss(cDirOri,cVerTiss,cDirDest,lImporta,aTags)
Local aFiles 	:= ""
Local nArq
Local cLinha 	:= ""
Local aCabec	:= {}
Local aItens 	:= {}
Local nVazio 	:= 0 //Variavel para controle de linhas vazias, pois com a conversão de XLS para CSV, foram geradas mais de 1k de linhas vazias.
Local cTab 		:= ""
Local cDesc		:= ""
Local cAntes	:= ""
Local cAlt 		:= ""
Local cLinAux	:= ""
Local cDepois	:= ""
Local aItemAux	:= {}
Local nAux		:= 2
Local nTam      := 0
Local nI        := 1
Local nPos      := 0
Local nPosicao  := 1
Local lOk		:= .f.

cDirOri 	:= AllTrim(cDirOri)
cDirDest 	:= AllTrim(cDirDest)
aFiles := (Directory(cDirOri + '\*.CSV'))

If Len(aFiles) == 0
	MsgStop('Nenhum arquivo .CSV encontrado em ' + cDirOri)
	Return PLSCONVTIS()
EndIf
oProcess:SetRegua1(Len(aFiles)) //Alimenta a primeira barra de progresso

For nArq := 1 To Len(aFiles)
	If FT_FUSE(cDirOri +'\'+ aFiles[nArq][1]) == 1			
		FT_FGOTOP()		
		nVazio	:= 0
		cTab 	:= ""
		cDesc	:= ""
		aCabec	:= {}
		aItens	:= {}
		oProcess:IncRegua1("Processando Arquivos")
		oProcess:SetRegua2(FT_FLastRec()) //Alimenta a segunda barra de progresso
		While !FT_FEOF() .AND. nVazio <= 10		
			oProcess:IncRegua2("Lendo Tabela: " + cTab)	
			cLinha 	:= FT_FREADLN()
			lOk		:= .f.
			If Substr(cLinha,1,1) == ';'
				nVazio++
				FT_FSKIP()
				Loop
						
			ElseIf 'Tabela' $ AllTrim(cLinha) .AND. Empty(cTab)
				cTab := AllTrim(cvaltochar(val(Substr(cLinha,8,3))))
				cTab := Iif(Len(cTab) == 1, '0' + cTab, cTab)	
			ElseIf Len(aCabec) == 0 
				If Empty(cTab)	
					nVazio += 10
					Loop
				EndIf
				aCabec := Separa(cLinha,";",.T.)
				ClearSpace(aCabec)
				
			ElseIf !Empty(cTab) .And.  Len(aCabec) <> 0
				if len(Separa(cLinha,";",.T.)) > Len(aCabec)
					while '"' $ cLinha
						cAntes 	:= substr(cLinha,1,at('"',cLinha)-1)
						cLinha 	:= substr(cLinha,at('"',cLinha)+1,len(cLinha))
						cAlt 	:= strtran(substr(cLinha,1,at('"',cLinha)-1),";","")
						cDepois := substr(cLinha,at('"',cLinha)+1,len(cLinha))
						cLinha	:= cAntes + cAlt + cDepois
					enddo
				elseif len(Separa(cLinha,";",.T.)) < Len(aCabec) .and. '"' $ cLinha					
					while !FT_FEOF() .and. !lOk
						FT_FSKIP()
						cLinha	+= FT_FREADLN()						
						if '"' $ FT_FREADLN()
							cAntes 	:= substr(cLinha,1,at('"',cLinha)-1)
							cLinha := substr(cLinha,at('"',cLinha)+1,len(cLinha))
							cAlt 	:= strtran(substr(cLinha,1,at('"',cLinha)-1),";","")
							cDepois := substr(cLinha,at('"',cLinha)+1,len(cLinha))
							cLinha	:= cAntes + cAlt + cDepois
							lOk	:= .t.
						endif						
					enddo

				endif	
				aAdd(aItens, Separa(cLinha,";",.T.))
				nTam	:= Len(aItens)
				//Verificação necessaria pois o .CSV estava quebrando algumas linhas após a conversão.
				If Len(aCabec) > Len(aItens[nTam])
					FT_FSKIP()
					While Empty(FT_FREADLN())
						FT_FSKIP()
					EndDo
					
					While !FT_FEOF() .and. (Empty(FT_FREADLN()) .OR. Len(aCabec) > Len(aItens[nTam]))
						If !Empty(FT_FREADLN()) .And. !((Len(Separa(FT_FREADLN(),";",.T.))- 1) + Len(aItens[nTam]) == Len(aCabec))
							If Len(cDesc) < 100
								cDesc += FT_FREADLN()		
							EndIf
						ElseIf SubStr(FT_FREADLN(), Len(FT_FREADLN()),1	) == ';'		
							If Len(cDesc) < 100
								cDesc += FT_FREADLN()		
							EndIf	
						ElseIf !Empty(FT_FREADLN()) 
							aItemAux	:= Separa(FT_FREADLN(),";",.T.)
							nTamItem	:= Len(aItemAux)
							nTamItem	:= Len(aItens[nTam])
							aItens[nTam][nTamItem]	+= cDesc
							For nAux := 2 To Len(aItemAux)
								aAdd(aItens[nTam],aItemAux[nAux])			
							Next	
						EndIf
						
						FT_FSKIP()
					EndDo
					Loop
					
					cLinha += FT_FREADLN()
					aAdd(aItens,Separa(cLinha,";",.T.))
					
				EndIf				
			EndIf
			
			nVazio := 0
			FT_FSKIP()
		EndDo
		
		If Len(aCabec) <> 0 .And. Len(aItens) <> 0 .And. !Empty(cTab)
			GeraXML(cTab,aCabec,aItens,cDirOri,cVerTiss,cDirDest,lImporta,aTags,aFiles[nArq][1])
		EndIf
	EndIf
Next

Return

//+-------------------------------------+
/*/{Protheus.doc} GeraXML 
Gera o arquivo XML
@author  Lucas Nonato 
@version P11 
@since   13/06/2016
/*/
//+-------------------------------------+

Static Function GeraXML(cTab,aCabec,aItens,cDirOri,cVerTiss,cDirDest,lImporta,aTags,aFiles)
Local cArqLocal 	:= ""
Local cXML      	:= ""
Local nHdl      	:= 0
Local aTag			:= {} 
Local nItens		:= 1
Local nTag			:= 1
Local cDir			:= ""
aTag := getTag(aCabec,aTags,aFiles)

//Nome do Arquivo 
cArqLocal := "/Item" + cTab + '-'+ cvaltochar(Randomize( 000000, 999999 )) + ".XML"
 
//Cria uma arquivo vazio em disco
If lImporta	
	If !ExistDir( "\tiss" )
		MakeDir( "\tiss" )
	EndIf
	cDir := '/tiss'
Else
	cDir := cDirDest
EndIf
nHdl := Fcreate(cDir+cArqLocal)
cXML := iniciaXml(cVerTiss, cTab )

oProcess:SetRegua2(Len(aItens)) //Alimenta a segunda barra de progresso
For nItens:= 1 To Len(aItens)
	
	cXML += Space(2) + '<Item>' + Chr(13) + Chr(10)
	oProcess:IncRegua2("Gerando XML: Tab " + cTab)
	
	For nTag := 1 To Len(aTag)
		cXML += Space(4) + '<'+ aTag[nTag]+ '>' + AllTrim(aItens[nItens][nTag]) + '</' + aTag[nTag] + '>' + Chr(13) + Chr(10)		
	Next
	
	cXML += Space(2) + '</Item>' + Chr(13) + Chr(10)
	//Validação para não dar String Size Overflow, escreve arquivo XML, e limpa a variavel cXML
	If Len(cXML) >= 1040000 
		cXML += '</DomainTable>'
		//Função escreve no arquivo TXT.
		FWRITE(nHdl,cXML)               
		//Fecha o arquivo em disco
		FCLOSE(nHdl)
		cXML := iniciaXml(cVerTiss, cTab )
		cArqLocal := "/Item" + cTab + '-'+ cvaltochar(Randomize( 000000, 999999 )) + ".XML"
 		nHdl := Fcreate(cDir+cArqLocal)	
	EndIf
	
	If cTab == '18' .And. Len(cXML) >= 900000 
		cXML += '</DomainTable>'
		//Função escreve no arquivo TXT.
		FWRITE(nHdl,cXML)               
		//Fecha o arquivo em disco
		FCLOSE(nHdl)
		cXML := iniciaXml(cVerTiss, cTab )
		cArqLocal := "/Item" + cTab + '-'+ cvaltochar(Randomize( 000000, 999999 )) + ".XML"
 		nHdl := Fcreate(cDir+cArqLocal)	
	EndIf
	
Next

cXML += '</DomainTable>'
//Função escreve no arquivo TXT.
FWRITE(nHdl,cXML)               
//Fecha o arquivo em disco
FCLOSE(nHdl)
  
Return

//+-------------------------------------+
/*/{Protheus.doc} getTag 
Gera as tags a partir do cabeçalho, caso tenha alguma divergencia em versões posteriores adicionar o array no inicio do fonte
@author  Lucas Nonato 
@version P11 
@since   13/06/2016
/*/
//+-------------------------------------+

Static Function getTag(aCabec, aTags,aFiles)
Local aReturn := {}
Local nI
For nI:=1 to Len(aCabec)
	nPos := aScan(aTags,{|x| aCabec[nI] $ AllTrim(x[2]) })
	If nPos > 0
		aAdd(aReturn,aTags[nPos][1])
	Else
		cRet +=  aCabec[nI] +"     "+ aFiles+ Chr(13) + Chr(10)		
	EndIf
	nPos := 0
Next

Return aReturn

//+-------------------------------------+
/*/{Protheus.doc} ClearSpace 
Remove arrays vazios do cabeçalho
@author  Lucas Nonato 
@version P11 
@since   13/06/2016
/*/
//+-------------------------------------+

Static Function ClearSpace(aCabec)
Local nPosVazio := aScan(aCabec,{|x| x == '' })

	While nPosVazio <> 0
		aSize(aCabec,nPosVazio-1)
		nPosVazio := aScan(aCabec,{|x| x == '' }) 
	EndDo
Return

//+-------------------------------------+
/*/{Protheus.doc} iniciaXml 
Cabeçalho do XML
@author  Lucas Nonato 
@version P11 
@since   13/06/2016
/*/
//+-------------------------------------+

Static Function iniciaXml(cVerTiss, cTab )

Local cXML := ''
cXML += '<?xml version="1.0" encoding="iso-8859-1"?>' + Chr(13) + Chr(10)
cXML += '<DomainTable xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema">' + Chr(13) + Chr(10)
cXML += Space(2) + '<TISSVersion>'+ cVerTiss +'</TISSVersion>'+ Chr(13) + Chr(10)
cXML += Space(2) + '<TableType>'+ cTab +'</TableType>' + Chr(13) + Chr(10)

Return cXml