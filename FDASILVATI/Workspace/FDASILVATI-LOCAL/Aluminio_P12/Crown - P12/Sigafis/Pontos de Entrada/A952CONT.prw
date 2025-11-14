#include "protheus.ch" 
#include "fileio.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³A952CONT  ³AUTOR: ³Katia Cilene Cruz      ³DATA: ³ 29/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gerar os lancamentos contabeis, a partir da apuracao de    ³±±
±±³          ³ IPI.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Livros Fiscais - Aluminio Coorporativo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function A952CONT()

// Acols5 - Variavel private do ponto de entrada        
Local _cArea952 := GetArea()
Local _a952 := Paramixb
Local _nTarray   := len(_a952)  
Local _x         := 1    
Local _nTotDeb   := 0
Local _nTotCrd   := 0  
Local _aCab      := {}
Local _aItens    := {}  
Local _cCCIPI    := GetMV("CE_CCIPI") //1140305
Local _cCDIPI    := GetMV("CE_CDIPI") //2130305
Local _cHist     := " "
Local _nValor    := 0
Local _dDataLanc := CTOD("")
Local _cSubLote  := space(3)
Local _cNumLote
Local _aCab      := {}
Local _aItens    := {}
Local _cLinha    := "000" 
Private lMsHelpAuto := .t. // Variavel padrao
Private lMsErroAuto := .f. // Variavel padrao

// No Fonte mata952 as linhas de lancamento são chumbadas '014', '015', '012', '002' , nao existe tabela, parametro, etc... 

DbSelectArea("SX5")
MsSeek(xFilial("SX5")+"09"+"FIS")
            
RecLock("SX5")  
_cNUMLote := SOMA1(Alltrim(SX5->X5_DESCRI))
SX5->X5_DESCRI := strzero(val(_cNumLote),6)
MsUnlock()

DbSelectArea("CT2")
_aCab:= {{"dDataLanc" ,ddatabase,NIL},;
{"cLote" ,Padr(_cNumlote,TamSx3("CT2_LOTE")[1]) ,NIL},;
{"cSubLote" ,GetMV("MV_SUBLOTE") ,NIL}}

For _x:= 1 to _nTarray  

    _cHist    := ''
    _aItens   := {}    
    _cNumLote := ''

    If Alltrim(_a952[_x][1]) = '014'
      
       _nTotDeb := _a952[_x][3]
       
    ElseIF Alltrim(_a952[_x][1]) = '015'  
      
       _nTotCrd := _a952[_x][3]
       
    Endif   
   

Next

_cHist   := "TRANSF.IPI A RECUPERAR P/IPI A RECOLHER"         
_cLinha := SOMA1(Alltrim(_cLinha))  
         
Begin Transaction
         
Aadd(_aItens, {{"CT2_FILIAL",xFilial("CT2") , NIL},;
{"CT2_LINHA" ,_clinha , NIL},;
{"CT2_MOEDLC","01" , NIL},;
{"CT2_DC" ,"3" , NIL},;
{"CT2_DEBITO",_cCDIPI , NIL},;
{"CT2_CREDIT",_cCCIPI , NIL},;
{"CT2_DCD" ,CtbDigCont(_cCDIPI), NIL},;
{"CT2_DCC" ,CtbDigCont(_cCCIPI), NIL},;                
{"CT2_VALOR" ,IIf(_nTotDeb > _nTotCrd,_nTotCrd, _nTotDeb) , NIL},;
{"CT2_ORIGEM","CTBE102" , NIL},;
{"CT2_HP" ,"" , NIL},;
{"CT2_HIST" ,_cHist , NIL}})

If len(_aCab) > 0 
   MSExecAuto( {|X,Y,Z| CTBA102(X,Y,Z)},_aCab,_aItens,3)       
Endif   
         
If lMsErroAuto
   DisarmTransaction()
   Break
Endif
         
If lMsErroAuto
   MostraErro() 
   RestArea(_cArea952)
   Return(_aLin952)
Endif
      
End Transaction      
      
RestArea(_cArea952)
    
return(_a952)
      
      
      