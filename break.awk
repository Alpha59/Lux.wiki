BEGIN{outfile="Home.md"}
{
    if($0 ~ /^#[^#]*$/){
	$1 = "";i
	name = $2;
	$2 = "";
	if(NR != 1){
		outfile = name$0".md";
	}
    	print "# "name$0 > outfile
	print name $0;
    }else{
    	print $0 >> outfile
    }
}
