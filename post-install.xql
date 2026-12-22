xquery version "3.1";

(:~
 : news.xql fetches the news feed over HTTP. Since eXist-db 6.4.2 only members
 : of the network access group ("system-network" by default) may reach the
 : network from a query. The query is handed to that group with the setgid
 : bit, so that everybody who may execute it can fetch the feed through it,
 : but not through any other query.
 :
 : The query must not stay with "guest": the owner of a resource may change
 : its content and its mode. It goes to the dba who installs the package.
 :)

declare namespace sm = "http://exist-db.org/xquery/securitymanager";

(: the collection the package was installed into :)
declare variable $target external;

declare variable $local:NETWORK_GROUP := "system-network";

let $query := xs:anyURI($target || "/news.xql")
return
    if (sm:group-exists($local:NETWORK_GROUP)) then (
        sm:chown($query, sm:id()//sm:real/sm:username/string()),
        sm:chgrp($query, $local:NETWORK_GROUP),
        sm:chmod($query, "r-xr-sr-x")
    ) else
        (: before 6.4.2 there is no such group and no such check :)
        ()
