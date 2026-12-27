<p:declare-step xmlns:p="http://www.w3.org/ns/xproc"
 xmlns:xlog="https://www.daliboris.cz/ns/xproc/logging/1.0"
 xmlns:xhtml="http://www.w3.org/1999/xhtml"
 version="3.0">

 <p:import href="../../xproc/log-xpc-lib.xpl" />

 <p:documentation>
  <xhtml:section>
   <xhtml:h1>Test of xlog:store</xhtml:h1>
   <xhtml:p>XML is stored indented also after a stylesheet with indent="no"; text and ZIP files are stored too.</xhtml:p>
  </xhtml:section>
 </p:documentation>

 <p:output port="result" primary="true" />

 <p:variable name="folder" select="'../results/store-indent'" />

 <p:xslt name="transformed">
  <p:with-input port="source"><p:inline exclude-inline-prefixes="#all"><a><b/><b/></a></p:inline></p:with-input>
  <p:with-input port="stylesheet" href="indent-no.xsl" />
 </p:xslt>
 <xlog:store name="xml" debug="true" output-directory="{$folder}" file-name="document.xml" step="5" base-uri="{static-base-uri()}" />
 <p:archive />
 <xlog:store name="zip" debug="true" output-directory="{$folder}" file-name="document.zip" base-uri="{static-base-uri()}" />
 <p:identity>
  <p:with-input><p:inline content-type="text/plain">text</p:inline></p:with-input>
 </p:identity>
 <xlog:store name="text" debug="true" output-directory="{$folder}" file-name="document.txt" base-uri="{static-base-uri()}" />

 <p:load depends="xml zip text" href="{p:urify($folder || '/0005-document.xml', static-base-uri())}" content-type="text/plain" />
 <p:variable name="lines" select="count(tokenize(string(/), '\n')[normalize-space()])" />
 <p:if test="$lines le 2">
  <p:error code="xlog:not-indented">
   <p:with-input>
    <p:inline exclude-inline-prefixes="#all"><xlog:error lines="{$lines}"><xlog:message>The stored XML is not indented.</xlog:message></xlog:error></p:inline>
   </p:with-input>
  </p:error>
 </p:if>
 <p:identity>
  <p:with-input><p:inline exclude-inline-prefixes="#all"><test passed="true" lines="{$lines}" /></p:inline></p:with-input>
 </p:identity>
</p:declare-step>
