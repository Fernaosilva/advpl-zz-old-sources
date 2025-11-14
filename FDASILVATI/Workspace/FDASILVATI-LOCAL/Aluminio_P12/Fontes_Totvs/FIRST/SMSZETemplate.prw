#Include 'Protheus.ch'

Function SmSZETemplate()
Local aTemplate

If SmCanTemplate("SZE")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("SZE", aTemplate)
	Endif
EndIf

Return

Static Function template()
Local aRet  := {}

aAdd(aRet,{'ZE_ENTIDAD','ZE_ORDEM','ZE_STATUS','ZE_OPMANUT','ZE_FCAMPO','ZE_UTAG','ZE_TPCAMPO','ZE_TPUMOV','ZE_EXPRESS','ZE_XML'})
aAdd(aRet,{"001","010","1","5","XML","XML","3","1","","<agent>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"    <active>false</active>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"</agent>"})
aAdd(aRet,{"001","020","1","34","EXPRESSAO","active","2","1","SA1->(A1_ATIVO == "+'"'+"1"+'"'+" .And. A1_UMOVATV == "+'"'+"1"+'"'+")",""})
aAdd(aRet,{"001","030","1","34","JSON","agentType.id","4","1","tipoagente",""})
aAdd(aRet,{"001","040","1","3","EXPRESSAO","login","2","1","JustChars(SA1->A1_CGC, "+'"'+"0123456789"+'"'+")",""})
aAdd(aRet,{"001","050","1","3","EXPRESSAO","password","2","1","Right(JustChars(SA1->A1_CGC, "+'"'+"0123456789"+'"'+"), 6)",""})
aAdd(aRet,{"001","060","1","34","A1_PESSOA","alternativeIdentifier","1","1","",""})
aAdd(aRet,{"001","070","1","34","A1_NOME","name","2","1","SA1->(Rtrim(A1_NOME)+"+'"'+" - "+'"'+"+A1_CGC+"+'"'+" - "+'"'+"+A1_PESSOA)",""})
aAdd(aRet,{"001","080","1","34","EXPRESSAO","centerwebUser","2","1",""+'"'+"FALSE"+'"'+"",""})
aAdd(aRet,{"001","090","1","34","EXPRESSAO","centerwebUserRole","2","1",""+'"'+"O"+'"'+"",""})
aAdd(aRet,{"001","100","1","34","EXPRESSAO","mobileUser","2","1",""+'"'+"TRUE"+'"'+"",""})
aAdd(aRet,{"001","110","1","34","EXPRESSAO","biUser","2","1",""+'"'+"FALSE"+'"'+"",""})
aAdd(aRet,{"001","120","1","3","EXPRESSAO","changePassword","2","1",""+'"'+"TRUE"+'"'+"",""})
aAdd(aRet,{"002","010","1","5","XML","XML","3","1","","<serviceLocal>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"    <active>false</active>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"</serviceLocal>"})
aAdd(aRet,{"002","020","1","34","EXPRESSAO","active","2","1","SA1->(A1_ATIVO == "+'"'+"1"+'"'+" .And. A1_UMOVATV == "+'"'+"1"+'"'+")",""})
aAdd(aRet,{"002","030","1","34","A1_PESSOA","alternativeIdentifier","1","1","",""})
aAdd(aRet,{"002","040","1","34","A1_NOME","description","2","1","SA1->(Rtrim(A1_NOME)+"+'"'+" - "+'"'+"+A1_CGC+"+'"'+" - "+'"'+"+A1_PESSOA)",""})
aAdd(aRet,{"002","050","1","34","A1_END","street","1","1","",""})
aAdd(aRet,{"002","060","1","34","A1_BAIRRO","cityNeighborhood","1","1","",""})
aAdd(aRet,{"002","070","1","34","A1_MUN","city","1","1","",""})
aAdd(aRet,{"002","080","1","34","A1_CEP","zipCode","1","1","",""})
aAdd(aRet,{"002","090","1","34","EXPRESSAO","accountable.id","2","1","Posicione("+'"'+"SA1"+'"'+",1,SA1->A1_VENDE1,"+'"'+"A1_UMOVID"+'"'+")",""})
aAdd(aRet,{"002","900","1","34","FUNCAO","FUNCAO","9","1","Sm020Tarefa","<schedule>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"  <agent>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"     <id>XIDVENDEDORX</id>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"  </agent>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"  <serviceLocal>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"     <id>XIDCLIENTEX</id>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"  </serviceLocal>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"  <activitiesOrigin>4</activitiesOrigin>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"  <date>XDATAX</date>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"  <hour>XHORAX</hour>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"  <activityRelationship>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"    <activity>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"      <alternativeIdentifier>PEDIDO</alternativeIdentifier>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"    </activity>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"  </activityRelationship>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"</schedule>"})
aAdd(aRet,{"003","010","1","5","XML","XML","3","1","","<item>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"    <active>false</active>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"</item>"})
aAdd(aRet,{"003","020","1","34","EXPRESSAO","active","2","1","SB1->(B1_ATIVO == "+'"'+"1"+'"'+" .And. B1_UMOVATV == "+'"'+"1"+'"'+")",""})
aAdd(aRet,{"003","030","1","34","B1_CODPROD","alternativeIdentifier","1","1","",""})
aAdd(aRet,{"003","040","1","34","B1_DESCRI","description","1","1","",""})
aAdd(aRet,{"003","050","1","34","JSON","subGroup.id","4","1","subgrupo",""})
aAdd(aRet,{"003","060","1","34","JSON","itemCategory.id","4","1","itemcategoria",""})
aAdd(aRet,{"003","070","1","34","B1_PRV1","CUSTOMIZADO","5","2","","batch/item/alternativeIdentifier/XCODIGOX/customFields.xml|"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"      <alternativeIdentifier>XCAMPOX</alternativeIdentifier>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"      <customFieldValues>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"          <customFieldValue>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"             <internalValue>XVALORX</internalValue>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"             <externalValue>XVALORX</externalValue>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"          </customFieldValue>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"      </customFieldValues>"})
aAdd(aRet,{"003","080","1","34","B1_OBSCOM","CUSTOMIZADO2","5","2","","batch/item/alternativeIdentifier/XCODIGOX/customFields.xml|"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"      <alternativeIdentifier>XCAMPOX</alternativeIdentifier>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"      <customFieldValues>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"          <customFieldValue>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"             <internalValue>XVALORX</internalValue>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"             <externalValue>XVALORX</externalValue>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"          </customFieldValue>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"      </customFieldValues>"})
aAdd(aRet,{"003","090","1","34","FUNCAO","FUNCAO","9","1","Sm020Foto",""})
aAdd(aRet,{"004","010","1","5","XML","XML","3","1","","<customEntityEntry>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"  <active>false</active>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"</customEntityEntry>"})
aAdd(aRet,{"004","020","1","34","EXPRESSAO","active","2","1","SE6->(E6_UMOVATV == "+'"'+"1"+'"'+")",""})
aAdd(aRet,{"004","030","1","34","E6_DESCRI","description","1","1","",""})
aAdd(aRet,{"004","040","1","34","E6_CODCND","alternativeIdentifier","1","1","",""})

Return aRet
