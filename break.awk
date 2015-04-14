BEGIN{outfile="Home.md"}
{
    if($0 ~ /^#[^#]*$/){
	$1 = "";i
	name = $2;
	$2 = "";
	outfile = name $0".md";
    	print "# "$0 >> outfile
	print $0;
    }else{
    	print $0 >> outfile
    }
}
