function addMessageCol(s, c){
	tempLog = [];
	tempLog[0] = {str: s, col: c};
	for(var i=0; i<array_length(messageLog); i++){
		tempLog[i + 1] = messageLog[i];
		if(i >= 90){ break; }
	}
	messageLog = tempLog;
	
}

function addMessage(s){
	addMessageCol(s, c_white);
}

