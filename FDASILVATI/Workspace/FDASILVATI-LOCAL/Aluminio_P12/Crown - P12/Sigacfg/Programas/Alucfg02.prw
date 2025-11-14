#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Alucfg02 บAutor  ณKatia Bugov (JMJ)   บ Data ณ  abr/2008   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Lista usuแrios                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

User Function alucfg02()

_aUsers     := Allusers(.T.)
_aName      := {}
_aNameb     := {}
_cArqTxt    := ''
_cEmpresas  := ''
_cStartPath	:= GetSrvProfString("Startpath","")

For x:=1 to len(_aUsers)

  _cEmpresas  := ''

  If ! _aUsers[x,01,17] //Se o usuario nao estiver bloqueado.
  
    For y:=1 to len(_aUsers[x,2,6])
    
        _cEmpresas+=_aUsers[x,2,6,y]+'/'
        
    Next    
    

     aadd( _aName, {_aUsers[x,1,1],_aUsers[x,1,2],_aUsers[x,1,4],_aUsers[x,1,12],_aUsers[x,1,13],_aUsers[x,1,14],_cEmpresas})
     
  Else   

    For y:=1 to len(_aUsers[x,2,6])
    
        _cEmpresas+=_aUsers[x,2,6,y]+'/'
        
    Next    
    

     aadd( _aNameb, {_aUsers[x,1,1],_aUsers[x,1,2],_aUsers[x,1,4],_aUsers[x,1,12],_aUsers[x,1,13],_aUsers[x,1,14],_cEmpresas})
     

  Endif 
   
Next

If !ApOleClient( 'MsExcel' )
	MsgStop("MsExcel nใo instalado.") //"MsExcel nใo instalado."
	Return(.f.)
Else    

_cArqTxt := "c:\mp8obj\excel\" + Criatrab(,.f.) + ".CSV"
//_cArqTxt := _cStartPath + Criatrab(,.f.) + ".CSV"

_nHdl    := fCreate(_cArqTxt)

_cLin	:= "Rela็ใo de Usuแrios Protheus;" + dtoc(dDatabase) + ";" + time()
_cLin	+= CHR(13)+CHR(10)

_cLin	+= CHR(13)+CHR(10)
	
_cLin += "ID;Usuario;Nome;Setor;Funcao;E-mail;Empresas"
    
_cLin	+= CHR(13)+CHR(10)

fWrite(_nHdl,_cLin)
	
For j := 1 To Len(_aName)	

	_cLin  := ""
        
    _Nx:=7
           
    For i := 1 to _Nx 

        If ValType(_aName[j,i]) = "N"
           _xLin	:= Replace(AllTrim(str(_aName[j,i],17,2)),".",",")
         Else
            _xLin  := _aName[j,i]
    	 Endif   
    	_cLin	+= iif(i==1,"",";") + _xLin
   	Next
    		
    _cLin	+= CHR(13)+CHR(10)
  	fWrite(_nHdl,_cLin)

Next
	
fClose(_nHdl)

oExcelApp:= MsExcel():New()
oExcelApp:WorkBooks:Open( _cArqTxt )
oExcelApp:SetVisible(.T.)
oExcelApp:Destroy()

Endif

If !ApOleClient( 'MsExcel' )
	MsgStop("MsExcel nใo instalado.") //"MsExcel nใo instalado."
	Return(.f.)
Else    

_cArqTxt := "c:\mp8obj\excel\" + Criatrab(,.f.) + ".CSV"
_nHdl    := fCreate(_cArqTxt)

_cLin	:= "Rela็ใo de Usuแrios Protheus Bloqueados;" + dtoc(dDatabase) + ";" + time()
_cLin	+= CHR(13)+CHR(10)

_cLin	+= CHR(13)+CHR(10)
	
_cLin += "ID;Usuario;Nome;Setor;Funcao;E-mail;Empresas"
    
_cLin	+= CHR(13)+CHR(10)

fWrite(_nHdl,_cLin)
	
For j := 1 To Len(_aNameb)	

	_cLin  := ""
        
    _Nx:=7
           
    For i := 1 to _Nx 

        If ValType(_aNameb[j,i]) = "N"
           _xLin	:= Replace(AllTrim(str(_aNameb[j,i],17,2)),".",",")
         Else
            _xLin  := _aNameb[j,i]
    	 Endif   
    	_cLin	+= iif(i==1,"",";") + _xLin
   	Next
    		
    _cLin	+= CHR(13)+CHR(10)
  	fWrite(_nHdl,_cLin)

Next
	
fClose(_nHdl)

oExcelApp:= MsExcel():New()
oExcelApp:WorkBooks:Open( _cArqTxt )
oExcelApp:SetVisible(.T.)
oExcelApp:Destroy()

Endif      

Return(.t.)
