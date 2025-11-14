#INCLUDE "PROTHEUS.CH"
#Include "AVERAGE.CH"
/*
Programa        : AVRETBC.PRW
Objetivo        : Integrar taxa de moeda do site banco central do Brasil
Autor           : Allan Oliveira Monteiro
Revisão         : Thiago Rinaldi Pinto - 02/12/2011 - Atualização das Taxas Fiscais.
Data/Hora       : 22/07/2010 
Obs.            :
*/


Class AvRetBC From AvImport

   Data aAltura
   Data aLargura
   Data aSelCpos
   Data aArqsCsv
   Data oDlgTela
   Data oBmp
   Data oMark1
   Data cDlgTit
   Data cFileWork1
   Data cDir 
   Data cGetFile        
   Data cCount
   Data cMvDirRet
   Data cMarca 
   Data oImport

   Method New()          // Instancia Objeto
   Method Init()         // Inicializa variáveis
   Method LerArquivo()   // Efetua Leitura do Arquivo (.CSV)
   Method CriaWork()     // Estrutura da Work 
   Method MarcaItem()    // Marcar flag no item
   Method MarcaTodos()   // Marcar/Desmarcar flag em todos os itens
   Method Integra()      // Gravação dos itens na tabela
   Method ValidInteg()   // Valida a itegração
   Method SetcMVTxEnvio()// Retorno do Parametro 
   
End Class   

//////////////////////////////////////////
//           Instanciador               //
//////////////////////////////////////////
Function AvRetBC
   Return AvRetBC():New() 

//////////////////////////////////////////
//           Método Construtor          //
//////////////////////////////////////////
Method New() Class AvRetBC 

oMainWnd:ReadClientCoords()

   ::aArqsCsv  := {}
   ::aAltura   := {oMainWnd:nTop+125,  oMainWnd:nLeft+5    } //{0,0}
   ::aLargura  := {oMainWnd:nBottom-60,oMainWnd:nRight - 10} //{700,1250} 
   ::aSelCpos  := {}
   ::oDlgTela  := NIL
   ::oMark1    := NIL
   ::cDlgTit   := "Retorno Banco Central do Brasil"
   ::cCount    := "5"
   ::cDir      := Space(200)
   ::cGetFile  := Space(200) 
   ::cFileWork1:= ""
   ::cMvDirRet := ""
   ::cMarca    := GetMark() 
   
   ::oImport   := AvImport():New()
   ::oImport:SetType("CSV")
   ::oImport:SetSeparador(";")
   ::oImport:SetDecSimb(",")

   
   

//////////////////////////////////////////
//           Método Init                //
////////////////////////////////////////// 
Method Init() Class AvRetBC 
  
   Local COLUNA_FINAL,nLinha
   Local aButtons := {}, aPos:= {}
   Local bOk, bCancel, lCloseOdlg 
   Private lInverte1 := .F.
    
   //Criação da Estrutura do Arquivo de Trabalho
   ::CriaWork()
   
   //Estrutura do objeto MsSelect 
   aAdd(::aSelCpos,{"WK_FLAG"     ,"",""                 }) 
   aAdd(::aSelCpos,{"WK_DTCTMOE"  ,"","Dt Cotacao Moeda" }) 
   aAdd(::aSelCpos,{"WK_CODISC"   ,"","Cod. Siscomex"    })  
   aAdd(::aSelCpos,{"WK_MOEDA"    ,"","Moeda"            }) 
   aAdd(::aSelCpos,{"WK_VLCOMP"   ,"","Vl. Compra"       }) 
   aAdd(::aSelCpos,{"WK_VLVEND"   ,"","Vl. Venda"        })
   aAdd(::aSelCpos,{"WK_VLFISC"   ,"","Vl. Fiscal"        })
   aAdd(::aSelCpos,{"WK_MSG"      ,"","Mensagem"         })                   
   
   
   //Botões da Tela de Manutenção
   aAdd(aButtons, {"OPEN",     {|| ::oImport:ChooseFile(),Processa({||::LerArquivo()},"","Processando",.T.) }, "Sel. Arq."}) 
//   aAdd(aButtons, {"SDUSEEK",  {|| Processa({||::LerArquivo()},"","Processando",.T.) }, "Ler arquivo" }) // SVG - 06/08/2010 - Leitura efetuada ao Selecionar o Arquivo.
   aAdd(aButtons, {"LBTIK",    {|| ::MarcaTodos(::cMarca), ::oMark1:oBrowse:Refresh()                       ,::oDlgTela },"Marc/Desm"})//FSY - 13/05/2013
   
   bOk     := {||Iif( lCloseOdlg := MsgYesNo("Deseja executar a integração ?","Aviso"),;
                 IIF(lCloseOdlg := ::ValidInteg(), (Processa({||::Integra()},"","Processando",.F.)),::oMark1:oBrowse:Refresh());//FSY - 13/05/2013
                 , lCloseOdlg := .F. ),Iif(lCloseOdlg,::OdlgTela:End(),)}
   bCancel := {||::OdlgTela:End()}
   
   Define MSDIALOG ::oDlgTela From ::aAltura[1],::aAltura[2] To ::aLargura[1],::aLargura[2] Title ::cDlgTit PIXEL    
   
      ::oDlgTela:lMaximized := .T.//FSY - 13/05/2013
   
      aPos := PosDlg(::oDlgTela)
      aPos[1] := 13

      ::oMark1       := MsSelect():New("WKESTR","WK_FLAG",,::aSelCpos,@lInverte1,@Self:cMarca,aPos)
      ::oMark1:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
      
      ::oMark1:bAval := {|| ::MarcaItem(::cMarca), ::oMark1:oBrowse:Refresh()} 
                          
   ACTIVATE MSDIALOG ::oDlgTela CENTERED ON INIT EnchoiceBar(oRetBC:oDlgTela,bOk,bCancel,,aButtons) 
   
Return 





//////////////////////////////////////////
//           Método CriaWork            //
//////////////////////////////////////////
Method CriaWork() Class AvRetBC
Local aEstruWork := {{"WK_FLAG"    ,"C",02,0}}
Local n1:= 0
Local n2:= 0
Local nInc := 0

   ::oImport:AddField("WK_DTCTMOE" ,"D",08,0) 
   ::oImport:AddField("WK_CODISC"  ,"C",03,0)
   ::oImport:AddField("WK_TIPO"    ,"C",01,0)
   ::oImport:AddField("WK_MOEDA"   ,"C",03,0)
   ::oImport:AddField("WK_VLCOMP"  ,"N",13,4)
   ::oImport:AddField("WK_VLVEND"  ,"N",13,4)
   ::oImport:AddField("WK_VLFISC"  ,"N",13,4)
   ::oImport:AddField("WK_PRCOMP"  ,"N",13,4)
   ::oImport:AddField("WK_PRVEND"  ,"N",13,4) 
      
   aEval(::oImport:aHeader, {|x| aAdd(aEstruWork, x) })
   
    aAdd(aEsTruWork,{"WK_MSG"    ,"C",50,0})
   
   If !(Select("WKESTR") <> 0)
      ::cFileWork1:=E_CriaTrab(,aEstruWork,"WKESTR")
   Else
      WKESTR->(__DbZaP())
   EndIf
   
Return Nil  



//////////////////////////////////////////
//           Método LerArquivo          //
//////////////////////////////////////////
Method LerArquivo() Class AvRetBC
Local nInc
Local cMsg := "Moeda não cadastrada", cMoeda := "", cMoeda2 := ""   // GFP - 10/08/2012 - Tratamento para integração de diversas Moedas
Local lDiversos := .T.   // GFP - 10/08/2012 - Tratamento para integração de diversas Moedas
   
   DbSelectArea("SYF")
   SYF->(DbSetOrder(1))
    
   If ::oImport:Import()
      WKESTR->(__DbZap())
      ProcRegua(Len(::oImport:aDados))   
      For nInc := 1 To Len(::oImport:aDados)
         WKESTR->(DbAppend())                                      
         WKESTR->WK_FLAG    := Space(2)
         WKESTR->WK_DTCTMOE := ::oImport:RetField("WK_DTCTMOE", nInc)
         WKESTR->WK_CODISC  := StrZero(Val(Self:oImport:RetField("WK_CODISC"  , nInc)),3)
         WKESTR->WK_MOEDA   := Posicione("SYF", 3, xFilial("SYF")+WKESTR->WK_CODISC, "YF_MOEDA")//::oImport:RetField("WK_MOEDA"  , nInc)
         WKESTR->WK_VLCOMP  := ::oImport:RetField("WK_VLCOMP" , nInc)
         WKESTR->WK_VLVEND  := ::oImport:RetField("WK_VLVEND" , nInc)
         SYF->(DbSetOrder(1))
         If !(SYF->(DbSeek(xFilial("SYF")+ AvKey(WKESTR->WK_MOEDA,"YF_MOEDA"))))
            WKESTR->WK_MSG := cMsg
         EndIf
         IncProc("Carregando os itens...")  
	  Next nInc
   EndIf 
   WKESTR->(DBGOTOP())


   //TRP - 02/12/2011 - Carregar as taxas Fiscais - Taxa de Venda ou Compra de dois dias antes.
   If EasyGParam("MV_INTTX",,"VENDA") == "VENDA"
      n2 := WKESTR->WK_VLVEND
   Else
      n2 := WKESTR->WK_VLCOMP   
   EndIf
   
   nInc:= 1
   
   // GFP - 10/08/2012 - Tratamento para integração de diversas Moedas
   Begin Sequence
      cMoeda := WKESTR->WK_MOEDA
      WKESTR->(DbSkip())
      cMoeda2 := WKESTR->WK_MOEDA
      WKESTR->(DbSkip(-1))
      If cMoeda == cMoeda2
         lDiversos := .F.
      EndIf
   End Sequence
   
   Do While WKESTR->(!EOF())
         
      If !lDiversos
         
         n1:= n2
         If nInc >= 2
            If EasyGParam("MV_INTTX",,"VENDA") == "VENDA"
               WKESTR->(DbSkip(-1))
               n2 := WKESTR->WK_VLVEND
               WKESTR->(DbSkip())
            Else
               WKESTR->(DbSkip(-1))
               n2 := WKESTR->WK_VLCOMP   
               WKESTR->(DbSkip())
            EndIf
         Else
            If EasyGParam("MV_INTTX",,"VENDA") == "VENDA"
               n2 := WKESTR->WK_VLVEND
            Else
               n2 := WKESTR->WK_VLCOMP 
            EndIf   
         Endif
      
         If nInc <> 2
            WKESTR->WK_VLFISC := n1 
         Else
            If EasyGParam("MV_INTTX",,"VENDA") == "VENDA"
               WKESTR->WK_VLFISC:= WKESTR->WK_VLVEND
            Else
               WKESTR->WK_VLFISC:= WKESTR->WK_VLCOMP
            Endif
         Endif
      
      Else    // GFP - 10/08/2012 - Tratamento para integração de diversas Moedas
      
         If SYE->(DbSeek(xFilial("SYE")+DtoS(WKESTR->WK_DTCTMOE - 2)+WKESTR->WK_MOEDA))  
            If EasyGParam("MV_INTTX",,"VENDA") == "VENDA"
               WKESTR->WK_VLFISC := SYE->YE_VLCON_C
            Else
               WKESTR->WK_VLFISC := SYE->YE_TX_COMP   
            EndIf
         Else
            If EasyGParam("MV_INTTX",,"VENDA") == "VENDA"
               WKESTR->WK_VLFISC:= WKESTR->WK_VLVEND
            Else
               WKESTR->WK_VLFISC:= WKESTR->WK_VLCOMP
            Endif
         EndIf
      
      EndIf   
      nInc++
      WKESTR->(DbSkip())
   Enddo
   
   WKESTR->(DBGOTOP())
   
   //WHRS TE-5918 521174 / MTRADE-1075 - Ponto de entrada Integração de Taxas Banco Central
	IF EasyEntryPoint('AVRETBC')
	   ExecBlock("AVRETBC",.F.,.F.,"APOS_LEITURA_CSV")
	ENDIF
	
   //RMD - 07/02/13
   Self:oMark1:oBrowse:Refresh()

Return Nil  


//////////////////////////////////////////
//           Método MarcaTodos            //
//////////////////////////////////////////
Method MarcaTodos(cMarca) Class AvRetBC
   Local nRec
   Local lCond := .F. 

   Begin Sequence
   
      nRec    := WKESTR->(RecNo())
      cMarca  := IF(!Empty(WKESTR->WK_FLAG),Space(2),cMarca)
      
      WKESTR->(dbGotop())
      While WKESTR->(!Eof())
         If !Empty(WKESTR->WK_MSG) .and. !Empty(cMarca) 
             lCond := .T.
         Else
            WKESTR->WK_FLAG := cMarca
         EndIf
         WKESTR->(DbSkip())
      EndDo
      
      If lCond
         MsgInfo("Existe(m) item(ns) que possui(em) a moeda não cadastrada. Para que possa(m) ser(em) selecionado(s) efetue o(s) cadastro(s) da(s) moeda(s).","Aviso" )
      EndIf
     
   End Sequence
   
   WKESTR->(DbGoTo(nRec)) 
   Self:oMark1:oBrowse:Refresh()//FSY - 13/05/2013

Return Nil


//////////////////////////////////////////
//           Método MarcaItem             //
//////////////////////////////////////////
Method MarcaItem(cMarca) Class AvRetBC

   cMarca  := IF(!Empty(WKESTR->WK_FLAG),Space(2),cMarca)
   
   
   If !Empty(WKESTR->WK_MSG) .And. !Empty(cMarca)
      MsgInfo("O item não pode ser selecionado, pois a moeda não está cadastrada. Efetue o cadastro da moeda para selecionar o item.", "Aviso")
   Else       
      WKESTR->WK_FLAG := cMarca
   EndIf

Return Nil
 

//////////////////////////////////////////
//           Método Integra             //
////////////////////////////////////////// 
Method Integra() Class AvRetBc 

Local nOpc, aCab := {}
Local nInc:= 0
Local lRet:= .T.
Private lMsErroAuto := .F. //MCF - 20/01/2017

   WKESTR->(DbGoTop()) 
   ProcRegua(WKESTR->(RecCount()))
       
   nInc:= 1
   
   While WKESTR->(!Eof()) .And. WKESTR->(!Bof())
   
      IF Empty(WKESTR->WK_FLAG)
         WKESTR->(DbSkip()) 
         IncProc("Integrando...")
         LOOP
      Else
         aAdd(aCab, {"YE_DATA"    , WKESTR->WK_DTCTMOE  , Nil})
         aAdd(aCab, {"YE_MOEDA"   , WKESTR->WK_MOEDA    , Nil})
         aAdd(aCab, {"YE_VLCON_C" , WKESTR->WK_VLVEND   , Nil})
         
         //TRP - 02/12/2011 - Não atualizar as duas primeiras Taxas Fiscais.
         If nInc > 2
            aAdd(aCab, {"YE_VLFISCA" , WKESTR->WK_VLFISC /*::SetcMVTxEnvio()*/   , Nil})
         Endif
         
         aAdd(aCab, {"YE_TX_COMP" , WKESTR->WK_VLCOMP   , Nil})
         
         SYE->(DbSetOrder(1))
         If SYE->(DbSeek(xFilial("SYE")+AvKey(WKESTR->WK_DTCTMOE,"YE_DATA")+AvKey(WKESTR->WK_MOEDA,"YE_MOEDA")))
            nOpc := 4
         Else
            nOpc := 3
         EndIf
         
         lMsErroAuto := .F.
         
          MsExecAuto({|x,y,z| EICA140(x, y, z) },aCab, Nil, nOpc)
         
         If lMsErroAuto //MCF - 20/01/2017
            MostraErro()
            lRet := .F.
            Exit
         EndIf
         
          IncProc("Integrando...")
          aCab := {}	         
      EndIf
      
      nInc ++
      
      WKESTR->(DbSkip())
   EndDo
   
   If lRet //MCF - 20/01/2017
      MsgInfo("Integração efetuada com Sucesso", "Aviso")
   EndIf

Return lRet

//////////////////////////////////////////
//           Método ValidInteg          //
//////////////////////////////////////////
Method ValidInteg() Class AvRetBC

lRet := .T. 

If WKESTR->(EOF()) .AND. WKESTR->(BOF())
   MsgInfo("Não existem dados no arquivo a serem integrados","Aviso")
   lRet := .F. 
EndIf
   
Return lRet
                                              
//////////////////////////////////////////
//           Método SetcMVTxEnvio       //
//////////////////////////////////////////
Method SetcMVTxEnvio() Class AvRetBC
Local nReturn := 0

If EasyGParam("MV_INTTX",,"VENDA") == "VENDA"
   nReturn := WKESTR->WK_VLVEND
Else
   nReturn := WKESTR->WK_VLCOMP   
EndIf

Return nReturn
