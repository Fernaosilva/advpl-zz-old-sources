#Include "AVERAGE.CH"

/*
Programa        : EASYWORK.PRW
Objetivo        : Criacao de tabelas temporarias
Autor           : Alessandro Alves Ferreira
Revisão         : 
Data/Hora       : 05/05/2011
Obs.            : 
*/


Function EasyWorks()
Return EasyWorks():New()

Class EasyWorks From AvObject
   Data aWorks
   Data cArquivo
   Data cDir
   
   Method New()
   Method NewWork()
   Method OpenWorkBase()
   Method GrvWorkBase()
   Method Create()
   Method AbreWork()
   Method Disponivel()
   Method CloseWorks()
   Method DelFiles()
   Method DeletaArquivo()
   Method LimpaWorkBase()
EndClass

Class EasyWork From AvObject
   Data cAlias     
   Data cTabela    
   Data cFileName                    //AAF/NCF - 13/09/2013 - Ajustes para melhora de performance Integ. Pedido Expo. Msg. Unica
   Data aCampos   
   Data aIndex    
   Data lAddIndex 
   Data cDriver   
   Data lVirtuais 
   Data lMemo     
   Data lShared   
   Data lFilial
   Data oEasyWorks
   
   Method New()
   Method Create()
EndClass

Method New(oEasyWorks) Class EasyWork
   _Super:New()
   Self:SetClassName("EasyWork")
   
   Self:cAlias    := NIL
   Self:cTabela   := NIL
   Self:aCampos   := NIL
   Self:aIndex    := NIL
   Self:lAddIndex := NIL
   Self:cDriver   := NIL
   Self:lVirtuais := NIL
   Self:lMemo     := NIL
   Self:lShared   := NIL
   Self:lFilial   := NIL
   
   Self:oEasyWorks:= oEasyWorks
Return Self

Method Create() Class EasyWork
Return Self:oEasyWorks:Create(Self:cAlias,Self:cTabela,Self:aCampos,Self:aIndex,Self:lAddIndex,Self:lFilial,Self:cDriver,Self:lVirtuais,Self:lMemo,Self:lShared,Self)   //AAF/NCF - 13/09/2013 - Ajustes para melhora de performance Integ. Pedido Expo. Msg. Unica

Method New() Class EasyWorks
   _Super:New()
   Self:SetClassName("EasyWork")
   
   Self:aWorks   := {}
   Self:cArquivo := "WorkFile"
   Self:cDir     := "\Comex" //"\Comex\" //FSM - 19/07/2012
Return Self

Method NewWork() Class EasyWorks
Return EasyWork():New(Self)

Method Create(cAlias,cTabela,aCampos,aIndex,lAddIndex,lFilial,cDriver,lVirtuais,lMemo,lShared,oWork) Class EasyWorks    //AAF/NCF - 13/09/2013 - Ajustes para melhora de performance Integ. Pedido Expo. Msg. Unica
Local aCpos     := {}
Local cFileName, cWorkName
Local i
Local lRet := .T.

Default lShared  := .F.
Default cTabela  := ""
Default aCampos  := {}
Default cDriver  := "TOPCONN"
Default lVirtuais:= .T.
Default lMemo    := .F.
Default lAddIndex:= .T.
Default lFilial  := .F.
Default aIndex   := {}

Begin Sequence
   
   //Abre arquivo de historico de works criadas
   If !Self:OpenWorkBase()
      lRet := .F.
      BREAK
   EndIf
   
   //Monta estrutura com base na tabela de referencia indicada
   If !Empty(cTabela) .AND. ChkFile(cTabela)
      aEval((cTabela)->(dbStruct())   ,{|X| IF(lFilial .OR. !("FILIAL" $ X[1]),aAdd(aCpos,X),)})
      aEval(GetVirtuais(cTabela,lMemo),{|X| aAdd(aCpos,X)})
   EndIf
   
   //Adiciona os indices da tabela de referencia indicada
   If !Empty(cTabela) .AND. lAddIndex
      If (cTabela)->(FieldPos(cTabela+"_FILIAL")) > 0
         cFilCpo := cTabela+"_FILIAL"
      ElseIf (cTabela)->(FieldPos(SubStr(cTabela,2,2)+"_FILIAL")) > 0
         cFilCpo := SubStr(cTabela,2,2)+"_FILIAL"
      EndIf
      
      aEval((cTabela)->(RetIndexKeys()),{|X,i| aAdd(aIndex,NIL), aIns(aIndex,i), aIndex[i] := if(lFilial,X,StrTran(X,cFilCpo+"+",""))})
   EndIf
   
   //Adiciona o campos extras recebidos
   aEval(aCampos,{|X| aAdd(aCpos,X)})
   
   If Select(cAlias) > 0
      (cAlias)->(DbCloseArea())
   EndIf
   
   //Pega numeracao disponivel para work
   Do While !Self:Disponivel(cWorkName,cDriver)
      cWorkName := "E_"+GetSX8NUM("TRB")
      ConfirmSX8()
   End Do
   
   //Quando a work é arquivo local, adiciona o zero no final para distinguir o nome dos arquivos de indice
   If cDriver == "TOPCONN"
      cFileName := cWorkName
   Else
      cFileName := cWorkName+"0"
   EndIf
   
   Self:GrvWorkBase(cWorkName,"0","TABELA",cDriver,"CRIANDO",cAlias)
   
   //Cria a work com a estrutura da tabela
   oWork:cFileName := cFileName
   
   dbCreate(cFileName,aCpos,cDriver)
   dbUseArea(.T.,cDriver,cFileName,cAlias,lShared,.F.)
   
   If Used()
      Self:GrvWorkBase(cWorkName,"0","TABELA",cDriver,"EM USO",cAlias)
   Else
      Self:GrvWorkBase(cWorkName,"0","TABELA",cDriver,"ERRO",cAlias)
      Self:Error("Nao foi possivel abrir arquivo temporario")
      BREAK
      lRet := .F.
   EndIf
   
   //Cria os Indices
   For i := 1 To Len(aIndex)
      Self:GrvWorkBase(cFileName,AllTrim(Str(i)),"INDICE",cDriver,"CRIANDO")
      (cAlias)->(dbCreateInd(cFileName+AllTrim(Str(i)),aIndex[i],&("{|| "+aIndex[i]+"}"),.F.))
      Self:GrvWorkBase(cFileName,AllTrim(Str(i)),"INDICE",cDriver,"EM USO")
   Next i
   
   (cAlias)->(dbCloseArea())

   //Mantem no objeto a lista das works em uso
   aAdd(Self:aWorks,{cAlias,cFileName,cDriver,lShared,Len(aIndex)})
     
   Self:AbreWork(cAlias)
   
End Sequence   

Return lRet

Method AbreWork(cAlias,cAliasNew) Class EasyWorks
Local lRet := .T.
Local i := 0
Default cAliasNew := cAlias

   If (nPosAlias := aScan(Self:aWorks,{|X| AllTrim(X[1]) == AllTrim(cAlias)})) > 0
      
      //Abre todos os indices
      dbUseArea(.T.,Self:aWorks[nPosAlias][3],Self:aWorks[nPosAlias][2],cAliasNew,Self:aWorks[nPosAlias][4],.F.)
      If Used()
         (cAliasNew)->(dbClearInd())
         For i := 1 To Self:aWorks[nPosAlias][5]
            (cAliasNew)->(dbSetIndex(Self:aWorks[nPosAlias][2]+AllTrim(Str(i)))) //(cAlias)->(dbSetIndex(Self:aWorks[nPosAlias][2]+AllTrim(Str(i))))
         Next i
      Else
         Self:Error("Erro ao abrir work "+cAlias+".")
         lRet := .F.
      EndIf
   Else
      Self:Error("Work "+cAlias+" não encontrada.")
      lRet := .F.
   EndIf
   
Return lRet

Method CloseWorks() Class EasyWorks
Local i

Begin Sequence
   If !Self:OpenWorkBase()
      BREAK
   EndIf
   
   For i := 1 To Len(Self:aWorks)
      If Select(Self:aWorks[i][1]) > 0
         (Self:aWorks[i][1])->(dbCloseArea())
      EndIf
      
      Self:GrvWorkBase(Self:aWorks[i][2],,,,"FECHADO")      
   Next i
   
   Self:DelFiles()
   Self:LimpaWorkBase()
   
   Self:aWorks := {}
End Sequence

Return Nil

Method LimpaWorkBase() Class EasyWorks
   If Self:OpenWorkBase(.T.)
      Workbase->(__dbPack())
      Workbase->(dbCloseArea())
   EndIf
Return Nil

Method DelFiles() Class EasyWorks
Local lRet := .T.

Begin Sequence
   
   If !Self:OpenWorkBase()
      BREAK
   EndIf
   
   WorkBase->(dbGoTop())
   Do While WorkBase->(!Eof())
      If WorkBase->(MsRLock())
         RecLock("WorkBase",.F.)
         if Select(WorkBase->ALIAS) > 0
            (WorkBase->ALIAS)->(dbCloseArea())
         EndIf
         If Self:DeletaArquivo(WorkBase->FILENAME,WorkBase->DRIVER,AllTrim(WorkBase->FILETYPE) == "INDICE")
            WorkBase->(dbDelete())
         EndIf
         WorkBase->(MsUnLock())
      EndIf
      
      WorkBase->(dbSkip())
   EndDo
   
End Sequence

Return lRet

Method Disponivel(cFileName,cDriver,lIndex) Class EasyWorks
Local lRet := .T.
//Local cOldArea := Alias()
Default lIndex := .F.

If !Empty(cFileName)
   If lIndex
      lRet := !MsFile(,cFileName,cDriver) 
   Else
      lRet := !MsFile(cFileName,,cDriver)
   EndIf
Else
   lRet := .F.
EndIf

Return lRet

Method DeletaArquivo(cFileName,cDriver,lIndex) Class EasyWorks
Local lRet := .T.
Local cRootPath := GetSrvProfString("ROOTPATH","") + "\System\"
Default lIndex := .F.

//If TCSQLEXEC("DROP TABLE "+cFileName) < 0
//TcDelFile(cFileName)

cFileName:= Alltrim(cFileName)  //TRP - 28/09/2012 - Utilização da função Alltrim. 

If lIndex .AND. MsFile("",cFileName,AllTrim(Upper(cDriver))) .AND. !MsErase("",cFileName,AllTrim(Upper(cDriver))) .OR. ;
   !lIndex .AND. MsFile(cFileName,,AllTrim(Upper(cDriver))) .AND.  !MsErase(cFileName,,AllTrim(Upper(cDriver))) //!Self:Disponivel(cFileName,cDriver)
   If AllTrim(Upper(cDriver)) == "TOPCONN"
      Self:Warning("Falha ao excluir arquivo temporário: "+TCSQLError())
   Else
      Self:Warning("Falha ao excluir arquivo temporário: "+Str(FError()))
   EndIf
   lRet := .F.
EndIf

If !lIndex .And. MsFile(cFileName,,AllTrim(Upper(cDriver))) .And.  !MsErase(cFileName,,AllTrim(Upper(cDriver)))
   lRet := .F.
Else
   If lIndex
      If AllTrim(Upper(cDriver)) <> "TOPCONN" .And. File(cRootPath+cFileName)
         If FErase(cRootPath+cFileName) <> 0
            lRet := .F.
         EndIf
      EndIf   
   EndIf
EndIf

If !lRet
   If AllTrim(Upper(cDriver)) == "TOPCONN"
      Self:Warning("Falha ao excluir arquivo temporário: "+TCSQLError())
   Else
      Self:Warning("Falha ao excluir arquivo temporário: "+Str(FError()))
   EndIf
EndIf

Return lRet

Method GrvWorkBase(cWorkName,cSeq,cFileType,cDriver,cStatus,cAlias) Class EasyWorks
Default cAlias := ""
cWorkName := IncSpace(cWorkName,Len(WorkBase->WORKNAME),.F.)
   
If ValType(cFileType) == "C"
   If AllTrim(Upper(cFileType)) == "TABELA"
      cFileName := AllTrim(cWorkName)+if(cDriver <> "TOPCONN",cSeq+GetDBExtension(),"")
   Else
      cFileName := AllTrim(cWorkName)+if(cDriver <> "TOPCONN",cSeq+IndexExt(),"")//OrdBagExt()
   EndIf
EndIf

If ValType(cSeq) == "C"
   If !WorkBase->(dbSeek(cWorkName+cSeq))
      //RecLock("WorkBase",.T.)
      WorkBase->(dbAppend(.F.))
      RecLock("WorkBase",.F.)
      
      WorkBase->WORKNAME := cWorkName
      WorkBase->FILESEQ  := cSeq
      WorkBase->FILENAME := cFileName//AllTrim(cWorkName)+if(cDriver <> "TOPCONN",cSeq+GetDBExtension(),"")
      WorkBase->FILETYPE := cFileType
      WorkBase->ALIAS    := cAlias
      WorkBase->DRIVER   := cDriver
      WorkBase->STATUS   := "ABERTO"
      WorkBase->DTCREATE := Date()
      WorkBase->(MsUnLock())
      
      WorkBase->(dbCommit())
   EndIf
   
   RecLock("WorkBase",.F.)
   WorkBase->STATUS   := cStatus
 
   //Nao dar unlock pois a work esta em uso
   If cStatus == "FECHADO"
      WorkBase->(MsUnLock())
   EndIf
Else
   WorkBase->(dbSeek(cWorkName))
   Do While WorkBase->(!Eof() .AND. WORKNAME == cWorkName)
      RecLock("WorkBase",.F.)
      WorkBase->STATUS   := cStatus
 
      //Nao dar unlock pois a work esta em uso
      If cStatus == "FECHADO"
         WorkBase->(MsUnLock())
      EndIf

      WorkBase->(dbSkip())
   EndDo
EndIf

Return Nil

Method OpenWorkBase(lExclusive) Class EasyWorks
Local cBarra:= "\", aEstru, cIndiceF                                     //AAF/NCF - 13/09/2013 - Ajustes para melhora de performance Integ. Pedido Expo. Msg. Unica
Local lRet := .T.
Default lExclusive := .F.

Begin Sequence  

  /* FSM - 19/07/2012 - Nopado - Tratamento indiferente para o Protheus.
  If IsSrvUnix()
     cBarra := "/"
  Else
     cBarra := "\"
  EndIf */
  
  If Select("WorkBase") > 0
     If !lExclusive
        BREAK
     Else
        WorkBase->(dbCloseArea())
     EndIf
  Endif
  
  If !File(::cDir+cBarra+::cArquivo+GetDBExtension())
     If !lIsDir(::cDir)
        MakeDir(::cDir)
     EndIf
     
     aEstru   := {}
     aAdd(aEstru,{"WORKNAME","C",8 ,0})
     aAdd(aEstru,{"FILESEQ" ,"C",2 ,0})
     aAdd(aEstru,{"FILENAME","C",15,0})
     aAdd(aEstru,{"FILETYPE","C",10,0})
     aAdd(aEstru,{"ALIAS"   ,"C",15,0})
     aAdd(aEstru,{"DRIVER"  ,"C",15,0})
     aAdd(aEstru,{"STATUS"  ,"C",10,0})
     aAdd(aEstru,{"DTCREATE","D",8 ,0})
          
     dbCreate(::cDir+cBarra+::cArquivo,aEstru)
  EndIf
  dbUseArea(.T.,,::cDir+cBarra+::cArquivo+GetDBExtension(),"WorkBase",!lExclusive,.F.)

  If NetErr()
     If !lExclusive
        ::Error("Não foi possível abrir o arquivo de controle de tabelas temporarias.")
     EndIf
     lRet := .F.
     BREAK
  EndIf
  
  cIndiceF := ::cDir+cBarra+::cArquivo+OrdBagExt()
  If __LocalDriver == "CTREE"
     cIndiceF := ::cDir+cBarra+::cArquivo    
  EndIf
  
  If !File(cIndiceF)
     dbCreateIndex(cIndiceF,"WORKNAME+FILESEQ",{|| CODIGO })
     If NetErr()
        ::Error("Não foi possível indexar o arquivo de controle de tabelas temporarias.")
        lRet := .F.
     EndIf
  EndIf
  
  dbSetIndex(cIndiceF)
  
End Sequence

Return lRet

Static Function RetIndexKeys()
Local aIndex := {}
Local i

If !Empty(Alias())
   
   For i := 1 To dbOrderInfo(9)//dbOrderInfo(DBOI_OrderCount)
      aAdd(aIndex,IndexKey(i))
   Next i
   
EndIf

Return aIndex

Static Function GetVirtuais(cAlias,lMemo)
Local aRet  := {}
Default lMemo := .F.

SX3->(dbSetOrder(1))
SX3->(dbSeek(cAlias))
Do While SX3->( !EoF() .AND. X3_ARQUIVO == cAlias )
   
   If SX3->X3_CONTEXT == "V" .AND. (lMemo .OR. SX3->X3_TIPO <> "M")
      aAdd(aRet,SX3->({X3_CAMPO,X3_TIPO,X3_TAMANHO,X3_DECIMAL}))
   EndIf
   
   SX3->(dbSkip())
EndDo

Return aRet
