#include "protheus.ch"      
Static __cPATHNFE := '\nfe'
Static __cConsult := '\db'
Static __cRDD := "DBFCDX"

Function NFE_CHKFILE(aTables)
Local cFileName                         
Local aStruct
Local cPath
Local nX 
PUBLIC __TTSInUse := .F.
PUBLIC __TTSPush := {}
PUBLIC __cLOgSiga:="NNNNNN"
If !File(__cPATHNFE)
	MakeDir(__cPATHNFE)
Endif
cPath := __cPATHNFE+__cConsult
If !File(cPath )
	MakeDir(cPath)
Endif
For nX := 1 To Len(aTables)
	cFileName := cPath+ "\" + aTables[nX][2]
	aStruct := aTables[nX][3]               
	If !File(cFileName)
		CreateDBF(cFileName,aStruct)
	Endif
	DbUseArea(.T.,__cRDD,cFileName,aTables[nX][1],.T.,.F.)
	DBSelecTArea(aTables[nX][1])
	BuildIndex(cFileName,aTables[nX][4])
	DbSetOrder(1)
Next nX
RETURN                         
//------------------------------------------------------------
Static Function CreateDBF(cFileName,aStruct)

DBCreate(cFileName,aStruct,__cRDD)

Return                                            
//------------------------------------------------------------
Static Function BuildIndex(cArquivo,aIndexs)
Local cIndice 
Local nX  
Local bBloco  
Local cPartName :=SubStr(cArquivo,1,At(".",cArquivo)-1)
Local cChave                           
If File(cPartName + ".CDX") //Existe
//	dbSetIndex( cIndice )
	Return
Endif
cIndice := RETFILENAME(cPartName + ".CDX")
For nX := 1 To Len(aIndexs)
	cChave  := aIndexs[nX]

/*	If ( File( OrdBagName( RetFileName(cIndice) )+".CDX" ) )
			MsgStop("Error on create/open indexes! Table: "+ RetFileName(cIndice) )
			Exit
	EndIf                
  */
	bBloco  := "{ || "+cChave +"}"
	ordCreate(cPartName,cIndice+AllTrim(Str(nX)),cChave,&(bBloco))
Next nX
Return

	



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³RetFileNam³ Autor ³ Cristiane Maeda		³ Data ³21.05.97  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna Nome do Arquivo sem Path e sem Extensao			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function RetFileName(cArquivo)
Local n := At(".",cArquivo)
Local ni:= RAt("\",cArquivo)

Return Upper(Substr(cArquivo,Iif(ni>0,ni+1,1),Iif(n>0,n-ni-1,Len(cArquivo)-ni)))
