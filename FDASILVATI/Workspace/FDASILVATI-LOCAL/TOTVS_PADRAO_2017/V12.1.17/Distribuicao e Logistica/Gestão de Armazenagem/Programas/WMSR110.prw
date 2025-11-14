#INCLUDE "PROTHEUS.CH"
#INCLUDE "WMSR110.CH"
//------------------------------------------------------------------------------------------//
//-------------------------Rotina que permite gerar um relatório da-------------------------//
//-------------------------------Busca de Saldo Para o Apanhe-------------------------------//
//------------------------------------------------------------------------------------------//
Function WMSR110()

   Local oReport
   Private nOS := 1
   Private nTB := 1
   Private nED := 1
   
   If SuperGetMv("MV_WMSNEW",.F.,.F.)
   	Return WMSR111()
   EndIf

   If Type("aLogSld") != "A"
      Return Nil
   EndIf

   oReport := ReportDef()
   oReport:PrintDialog()

Return

//-------------------------------------------------------------------------------------//
//-------------------------Define as propriedades do relatório-------------------------//
//-------------------------------------------------------------------------------------//
Static Function ReportDef()

   Local oReport, oSection1, oSection2, oSection3
   Local bRegraWms := Nil

   oReport  := TReport():New('WMSR110',STR0001,'',{|oReport| ReportPrint(oReport)},'') //"Busca Saldo" 
   oReport:HideParamPage()

   //1=Lote;2=Nr de Serie;3=Data/Seq.Abastecimento;4=Data
   bRegraWms := {||,Iif(aLogSld[nOS,6]==1,STR0002/*"Lote"*/,Iif(aLogSld[nOS,6]==2,STR0003/*"Serie"*/,Iif(aLogSld[nOS,6]==3,STR0004/*"Seq./Data"*/,Iif(aLogSld[nOS,6]==4,STR0005/*"Data"*/,''))))}
   oSection1 := TRSection():New(oReport, STR0006) //"Ordem de Serviço"
   TRCell():New(oSection1,'DCF_CARGA' ,'DCF',/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{||,aLogSld[nOS,1]})
   TRCell():New(oSection1,'DCF_DOCTO' ,'DCF',,,,,{||,aLogSld[nOS,2]})
   TRCell():New(oSection1,'DCF_CODPRO','DCF',,,,,{||,aLogSld[nOS,3]})
   TRCell():New(oSection1,'B1_DESC'   ,'SB1',,,,,{||,aLogSld[nOS,4]})
   TRCell():New(oSection1,'DCF_QUANT' ,'DCF',,,,,{||,aLogSld[nOS,5]})
   TRCell():New(oSection1,'DCF_REGRA' ,'DCF',,,10,,bRegraWms)
   oSection1:SetHeaderBreak(.T.)
   oSection1:Cell('DCF_REGRA'):SetAutoSize(.T.)
   TRBreak():New(oSection1,{||oSection1:Cell('DCF_CARGA'):uPrint+oSection1:Cell('DCF_DOCTO'):uPrint+oSection1:Cell('DCF_CODPRO'):uPrint},STR0006,.F.,'DCF_QUEBRA',.F.) //"Ordem de Serviço"

   oSection2 := TRSection():New(oSection1, STR0007) //"Tipo Busca"
   TRCell():New(oSection2,'TIP_BUSCA',,STR0007,'@#',100,,{||,aLogSld[nOS,7,nTB,1]}) //"Tipo Busca"
   oSection2:SetHeaderBreak(.T.)
   oSection2:Cell('TIP_BUSCA'):SetAutoSize(.T.)
   TRBreak():New(oSection2,oSection2:Cell('TIP_BUSCA'),STR0007,.F.,'TIP_BUSCA',.F.) //"Tipo Busca"

   oSection3 := TRSection():New(oSection2, STR0008) //"Endereços"
   TRCell():New(oSection3,'BF_ESTFIS' ,'SBF',/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{||,aLogSld[nOS,7,nTB,2,nED,1]})
   TRCell():New(oSection3,'BF_LOCALIZ','SBF',,,,,{||,aLogSld[nOS,7,nTB,2,nED,2]})
   TRCell():New(oSection3,'BF_LOTECTL','SBF',,,,,{||,aLogSld[nOS,7,nTB,2,nED,3]})
   TRCell():New(oSection3,'B8_DTVALID','SB8',,,,,{||,aLogSld[nOS,7,nTB,2,nED,4]})
   TRCell():New(oSection3,'BF_SALDO'  ,,STR0009,Posicione('SX3',2,'BF_QUANT','X3_PICTURE'),TamSX3('BF_QUANT')[1],,{||,aLogSld[nOS,7,nTB,2,nED,5]},'LEFT') //"Saldo SBF"
   TRCell():New(oSection3,'BF_QTDSPR' ,,STR0014,Posicione('SX3',2,'BF_QUANT','X3_PICTURE'),TamSX3('BF_QUANT')[1],,{||,aLogSld[nOS,7,nTB,2,nED,6]},'LEFT') //"Saldo RF"
   TRCell():New(oSection3,'BF_SOLIC'  ,,STR0010,Posicione('SX3',2,'BF_QUANT','X3_PICTURE'),TamSX3('BF_QUANT')[1],,{||,aLogSld[nOS,7,nTB,2,nED,7]},'LEFT') //"Solicitado"
   TRCell():New(oSection3,'BF_UTILZ'  ,,STR0011,Posicione('SX3',2,'BF_QUANT','X3_PICTURE'),TamSX3('BF_QUANT')[1],,{||,aLogSld[nOS,7,nTB,2,nED,8]},'LEFT') //"Utilizado"
   TRCell():New(oSection3,'BF_MSGINFO',,STR0012,'@#',50,,{||,aLogSld[nOS,7,nTB,2,nED,9]}) //"Mensagem"
   oSection3:Cell('BF_MSGINFO'):SetAutoSize(.T.)

Return(oReport)

//-------------------------------------------------------------------------------------------//
//-------------------------Executa a impressão da seção do relatório-------------------------//
//-------------------------------------------------------------------------------------------//
Static Function ReportPrint(oReport)

   Local oSection1 := oReport:Section(1)
   Local oSection2 := oSection1:Section(1)
   Local oSection3 := oSection2:Section(1)
   Local nOS1 := 1
   Local nTB1 := 1
   Local nED1 := 1  
   Local nSaldo := 0
   Local cMensagem := ""
   Local oBrush := TBrush():New(,CLR_HBLUE)

   oReport:SetMeter(Len(aLogSld))
   oSection1:Init()
   For nOS1 := 1 To Len(aLogSld)
      nOS := nOS1
      oSection1:PrintLine()
      oSection2:Init()
      For nTB1 := 1 To Len(aLogSld[nOS,7])
         nTB := nTB1
         oSection2:PrintLine()
         oSection3:Init()
         For nED1 := 1 To Len(aLogSld[nOS,7,nTB,2])
            nED := nED1
            //-- Se a linha atual trata-se de uma mensagem do reabastecimento, desconsidera a mesma
            If !aLogSld[nOS,7,nTB,2,nED,10]
               nSaldo := aLogSld[nOS,7,nTB,2,nED,7] - aLogSld[nOS,7,nTB,2,nED,8]
            EndIf
            oSection3:PrintLine()
         Next
         oSection3:Finish()
      Next
      oSection2:Finish()
      //Se sobrou saldo deste produto, deve imprimir uma mensagem
      If nSaldo > 0
         cMensagem := WmsFmtMsg(STR0013,{{"[VAR01]",aLogSld[nOS,3]},{"[VAR02]",Str(nSaldo)}}) // Produto [VAR01] não foi totalmente atendido. Saldo restante: [VAR02]. Atenção! As movimentações desta OS foram estornadas.
         oReport:PrintText(cMensagem,,,255)
      EndIf 
      oReport:FillRect({oReport:nRow,oReport:nCol,oReport:nRow+3,oReport:oPage:nHorzRes},oBrush)
      oReport:SkipLine(1)
      oReport:IncMeter()
   Next
   oSection1:Finish()
   oBrush := Nil

Return