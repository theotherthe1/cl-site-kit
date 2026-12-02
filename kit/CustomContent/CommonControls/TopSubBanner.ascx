<%@ Control Language="vb" EnableViewState = False AutoEventWireup="false" Codebehind="TopSubBanner.ascx.vb" Inherits="CitrusStore.CitrusStore.TopSubBanner" TargetSchema="http://schemas.microsoft.com/intellisense/nav4-0" %>

<%@ Register TagPrefix="uc1" TagName="BannerCollectionDisplay" src="/SiteSpecific/CustomContent/controls/BannerCollectionDisplayGrid.ascx" %>
<%@ Register TagPrefix="uc1" TagName="BannerCollectionSplide" src="/SiteSpecific/CustomContent/Controls/BannerCollectionSplide.ascx" %>


<link rel="stylesheet" href="/sitespecific/customcontent/assets/splide/css/splide.min.css" />
<script defer src="/sitespecific/customcontent/assets/splide/js/splide.min.js"></script>
<script defer src="/sitespecific/customcontent/assets/splide/js/splide-config.js?v7"></script>

<script>
/* SITE-WIDE NAV MODES. The body-class modes (03) were set only on <body> in
   default.aspx, so every interior page (PLP, PDP, basket, pages/) rendered
   the plain bar. This control renders on every page, inside <body>, so it
   reads --navModes from 01 and adds the named classes there. Inline and
   synchronous: it runs after the stylesheets in <head> (an inline script
   waits for them) and before the page paints, so no flash.
   Only the modes that are safe everywhere are honoured; cl-nav-over-hero
   needs a full-bleed image under the bar and stays a default.aspx-only
   class. No --navModes in 01 = no change, identical to before. */
(function () {
    var allowed = { 'cl-search-exposed': 1, 'cl-nav-2row': 1 };
    var raw = getComputedStyle(document.documentElement).getPropertyValue('--navModes');
    var names = raw.replace(/["']/g, ' ').split(/\s+/);
    for (var i = 0; i < names.length; i++) {
        if (allowed[names[i]]) { document.body.classList.add(names[i]); }
    }
})();
</script>


<div class="wrapper">
	<div class="grid fixed">
		<div class="container ctaContainer">
			<uc1:BannerCollectionDisplay ID="BannerCollectionDisplayCTA" runat="server" bannerid="3"
				bannerLimit="12" imageSizing="imgCtr75" />
		</div>
	</div>
</div>
