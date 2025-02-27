/***********************************************************************
 * FILE: jquery.ptTimeSelect.js
 * 
 * 		jQuery plug in for displaying a popup that allows a user
 * 		to define a time and set that time back to a form's input
 * 		field.
 * 
 * 
 * VERSION:  
 * 
 *      - Version 0.7.3
 * 
 * AUTHOR:
 * 
 * 		*Paul T.*
 * 
 * 		- <http://www.purtuga.com>
 * 		- <http://pttimeselect.sourceforge.net>
 * 
 * 
 * DEPENDECIES:
 * 
 * 		-	jQuery.js
 * 			<http://docs.jquery.com/Downloading_jQuery>
 * 
 * 
 * LICENSE:
 * 
 * 		Copyright (c) 2007 Paul T. (purtuga.com)
 *		Dual licensed under the:
 *
 * 		-	MIT
 * 			<http://www.opensource.org/licenses/mit-license.php>
 * 
 * 		-	GPL
 * 			<http://www.opensource.org/licenses/gpl-license.php>
 * 
 * INSTALLATION:
 * 
 * There are two files (.css and .js) delivered with this plugin and
 * that must be incluced in your html page after the jquery.js library,
 * and prior to making any attempts at using it. Both of these are to
 * be included inside of the 'head' element of the document.
 * |
 * |	<link rel="stylesheet" type="text/css" href="jquery.ptTimeSelect.css" />
 * |	<script type="text/javascript" src="jquery.ptTimeSelect.js"></script>
 * |
 * 
 * USAGE:
 * 
 * 	-	See <$(ele).ptTimeSelect()>
 * 
 * 
 * 
 * LAST UPDATED:
 * 
 * 		- $Date: 2011/10/16 16:42:30 $
 * 		- $Author: paulinho4u $
 * 		- $Revision: 1.7 $
 * 
 * 
 **********************************************************************/

jQuery.ptTimeSelect = {
	version: "0.7.3"
};

/***********************************************************************
 * PROPERTY: jQuery.ptTimeSelect.options
 * 		The default options for all timeselect attached elements. Can be
 * 		overwriten wiht <jQuery.fn.ptTimeSelect()>
 * 
 * 	containerClass	-	
 * 
 * 
 */
jQuery.ptTimeSelect.options = {
		containerClass: undefined,
		containerWidth: undefined,
		hoursLabel: 'Hora',
		minutesLabel: 'Minutos',
		setButtonLabel: 'OK',
		popupImage: undefined,
		onFocusDisplay: true,
		zIndex: 10,
		onBeforeShow: undefined,
		onClose: undefined
};


/***********************************************************************
 * METHOD: jQuery.ptTimeSelect._ptTimeSelectInit()
 * 		Internal method. Called when page is initalized to add the time
 * 		selection area to the DOM.
 * 
 * PARAMS:
 * 
 * 		none.
 * 
 * RETURNS:
 * 
 * 		nothing.
 * 
 * 
 */
jQuery.ptTimeSelect._ptTimeSelectInit = function () {
	jQuery(document).ready(
		function () {
			//if the html is not yet created in the document, then do it now
			if (!jQuery('#ptTimeSelectCntr').length) {
				jQuery("body").append(
						'<div id="ptTimeSelectCntr" class="">'
					+	'		<div class="ui-widget ui-widget-content ui-corner-all">'
					+	'		<div class="ui-widget-header ui-corner-all">'
					+	'			<div id="ptTimeSelectCloseCntr" style="float: right;">'
					+	'				<a href="#" onclick="jQuery.ptTimeSelect.closeCntr(); return false;" '
					+	'						onmouseover="jQuery(this).removeClass(\'ui-state-default\').addClass(\'ui-state-hover\');" '
					+	'						onmouseout="jQuery(this).removeClass(\'ui-state-hover\').addClass(\'ui-state-default\');"'
					+	'						class="ui-corner-all ui-state-default">'
					+	'					<span class="ui-icon ui-icon-circle-close">X</span>'
					+	'				</a>'
					+	'			</div>'
					+	'			<div id="ptTimeSelectUserTime" style="float: left;">'
					+	'				<span id="ptTimeSelectUserSelHr">01</span> : '
					+	'				<span id="ptTimeSelectUserSelMin">00</span> '
					+	'				<span id="ptTimeSelectUserSelAmPm">AM</span>'
					+	'			</div>'
					+	'			<br style="clear: both;" /><div></div>'
					+	'		</div>'
					+	'		<div class="ui-widget-content ui-corner-all">'
					+	'			<div>'
					+	'				<div class="ptTimeSelectTimeLabelsCntr">'
					+	'					<div class="ptTimeSelectLeftPane" style="width: 25%; text-align: center; float: left;" class="">Hour</div>'
					+	'					<div class="ptTimeSelectRightPane" style="width: 75%; text-align: center; float: left;">Minutes</div>'
					+	'				</div>'
					+	'				<div>'
					+	'					<div style="float: left; width: 25%;">'
					+	'						<div class="ui-widget-content ptTimeSelectLeftPane">'
					+	'							<div class="ptTimeSelectHrAmPmCntr">'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;" '
					+	'										style="display: block; width: 45%; float: left;">AM</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;" '
					+	'										style="display: block; width: 45%; float: left;">PM</a>'
					+	'								<br style="clear: left;" /><div></div>'
					+	'							</div>'
					+	'							<div class="ptTimeSelectHrCntr">'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">1</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">2</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">3</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">4</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">5</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">6</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">7</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">8</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">9</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">10</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">11</a>'
					+	'								<a class="ptTimeSelectHr ui-state-default" href="#" onclick="void(0);return false;">12</a>'
					+	'								<br style="clear: left;" /><div></div>'
					+	'							</div>'
					+	'						</div>'
					+	'					</div>'
					+	'					<div style="width: 75%; float: left;">'
					+	'						<div class="ui-widget-content ptTimeSelectRightPane">'
					+	'							<div class="ptTimeSelectMinCntr">'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">00</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">01</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">02</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">03</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">04</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">05</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">06</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">07</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">08</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">09</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">10</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">11</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">12</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">13</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">14</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">15</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">16</a>'
                                        +	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">17</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">18</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">19</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">20</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">21</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">22</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">23</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">24</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">25</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">26</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">27</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">28</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">29</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">30</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">31</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">32</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">33</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">34</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">35</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">36</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">37</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">38</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">39</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">40</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">41</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">42</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">43</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">44</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">45</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">46</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">47</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">48</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">49</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">50</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">51</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">52</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">53</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">54</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">55</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">56</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">57</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">58</a>'
					+	'								<a class="ptTimeSelectMin ui-state-default" href="#" onclick="void(0);return false;">59</a>'
					+	'								<br style="clear: left;" /><div></div>'
					+	'							</div>'
					+	'						</div>'
					+	'					</div>'
					+	'				</div>'
					+	'			</div>'
					+	'			<div style="clear: left;"></div>'
					+	'		</div>'
					+	'		<div id="ptTimeSelectSetButton">'
					+	'			<a href="#" onclick="jQuery.ptTimeSelect.setTime(); return false;"'
					+	'					onmouseover="jQuery(this).removeClass(\'ui-state-default\').addClass(\'ui-state-hover\');" '
					+	'						onmouseout="jQuery(this).removeClass(\'ui-state-hover\').addClass(\'ui-state-default\');"'
					+	'						class="ui-corner-all ui-state-default">'
					+	'				SET'
					+	'			</a>'
					+	'			<br style="clear: both;" /><div></div>'
					+	'		</div>'
					+	'		<!--[if lte IE 6.5]>'
					+	'			<iframe style="display:block; position:absolute;top: 0;left:0;z-index:-1;'
					+	'				filter:Alpha(Opacity=\'0\');width:3000px;height:3000px"></iframe>'
					+	'		<![endif]-->'
					+	'	</div></div>'
				);
				
				var e = jQuery('#ptTimeSelectCntr');

				// Add the events to the functions
				e.find('.ptTimeSelectMin')
					.bind("click", function(){
						jQuery.ptTimeSelect.setMin($(this).text());
	 				});
				
				e.find('.ptTimeSelectHr')
					.bind("click", function(){
						jQuery.ptTimeSelect.setHr($(this).text());
	 				});
				
				$(document).mousedown(jQuery.ptTimeSelect._doCheckMouseClick);			
			}//end if
		}
	);
}(); /* jQuery.ptTimeSelectInit() */


/***********************************************************************
 * METHOD: jQuery.ptTimeSelect.setHr(h)
 * 		Sets the hour selected by the user on the popup.
 * 
 * 
 * PARAMS:
 * 
 * 		h -	[int] interger indicating the hour. This value is the same
 * 			as the text value displayed on the popup under the hour.
 * 			This value can also be the words AM or PM.
 * 
 * 
 * RETURN:
 * 
 * 		none
 */
jQuery.ptTimeSelect.setHr = function(h) {
	if (	h.toLowerCase() == "am"
		||	h.toLowerCase() == "pm"
	) {
		jQuery('#ptTimeSelectUserSelAmPm').empty().append(h);
	} else {
		if(h<10) h="0"+h;
                jQuery('#ptTimeSelectUserSelHr').empty().append(h);
	}
}/* END setHr() function */
	
/***********************************************************************
 * METHOD: jQuery.ptTimeSelect.setMin(m)
 * 		Sets the minutes selected by the user on the popup.
 * 
 * 
 * PARAMS:
 * 
 * 		m -	[int] interger indicating the minutes. This value is the same
 * 			as the text value displayed on the popup under the minutes.
 * 
 * 
 * RETURN:
 * 
 * 		none
 */
jQuery.ptTimeSelect.setMin = function(m) {
	jQuery('#ptTimeSelectUserSelMin').empty().append(m);
}/* END setMin() function */
	
/***********************************************************************
 * METHOD: jQuery.ptTimeSelect.setTime()
 * 		Takes the time defined by the user and sets it to the input
 * 		element that the popup is currently opened for.
 * 
 * 
 * PARAMS:
 * 
 * 		none.
 * 
 * 
 * RETURN:
 * 
 * 		none
 */
jQuery.ptTimeSelect.setTime = function() {
	var tSel = jQuery('#ptTimeSelectUserSelHr').text()
				+ ":"
				+ jQuery('#ptTimeSelectUserSelMin').text()
				+ " "
				+ jQuery('#ptTimeSelectUserSelAmPm').text()
	
        jQuery(".isPtTimeSelectActive").val(tSel);
        //jQuery(".isPtTimeSelectActive").each(function(){$(this.id).val("Pruebas");alert(this.id + " = " + $(this.id).val());});
	this.closeCntr();
}/* END setTime() function */
	
/***********************************************************************
 * METHOD: jQuery.ptTimeSelect.openCntr()
 * 		Displays the time definition area on the page, right below
 * 		the input field.  Also sets the custom colors/css on the
 * 		displayed area to what ever the input element options were
 * 		set with.
 * 
 * PARAMS:
 * 
 * 		uId	-	STRING. Id of the element for whom the area will
 * 				be displayed. This ID was created when the 
 * 				ptTimeSelect() method was called.
 * 
 * RETURN:
 * 
 * 		nothing.
 * 
 */
jQuery.ptTimeSelect.openCntr = function (ele) {
	jQuery.ptTimeSelect.closeCntr()
	jQuery(".isPtTimeSelectActive").removeClass("isPtTimeSelectActive");
	var cntr			= jQuery("#ptTimeSelectCntr");
	var i				= jQuery(ele).eq(0).addClass("isPtTimeSelectActive");
	var opt				= i.data("ptTimeSelectOptions");
	var style			= i.offset();
	style['z-index']	= opt.zIndex;
	style.top			= (style.top + i.outerHeight());
	if (opt.containerWidth) {
		style.width = opt.containerWidth;
	}
	if (opt.containerClass) {
		cntr.addClass(opt.containerClass);
	}
	cntr.css(style);
	var hr	= '01';
	var min	= '00';
	var tm	= 'AM';
	if (i.val()) {
		var re = /([0-9]{1,2}).*:.*([0-9]{2}).*(PM|AM)/i;
		var match = re.exec(i.val());
		if (match) {
			hr	= match[1] || '01';
			min	= match[2] || '00';
			tm	= match[3] || 'AM';
		}
	}
	cntr.find("#ptTimeSelectUserSelHr").empty().append(hr);
	cntr.find("#ptTimeSelectUserSelMin").empty().append(min);
	cntr.find("#ptTimeSelectUserSelAmPm").empty().append(tm);
	cntr.find(".ptTimeSelectTimeLabelsCntr .ptTimeSelectLeftPane")
		.empty().append(opt.hoursLabel);
	cntr.find(".ptTimeSelectTimeLabelsCntr .ptTimeSelectRightPane")
		.empty().append(opt.minutesLabel);
	cntr.find("#ptTimeSelectSetButton a").empty().append(opt.setButtonLabel);
	if (opt.onBeforeShow) {
		opt.onBeforeShow(i, cntr);
	}
	cntr.slideDown("fast");
		
}/* END openCntr() function */
	
/***********************************************************************
 * METHOD: jQuery.ptTimeSelect.closeCntr()
 * 		Closes (hides it) the popup container.
 * 
 * PARAMS:
 * 
 * 		@param {Object} i	-	Optional. The input field for which the
 * 								container is being closed.
 * 
 * RETURN:
 * 
 * 		none 
 * 
 */
jQuery.ptTimeSelect.closeCntr = function(i) {
	var e = $("#ptTimeSelectCntr");
	if (e.is(":visible") == true) {
		
		// If IE, then check to make sure it is realy visible
		if (jQuery.support.tbody == false) {
			if (!(e[0].offsetWidth > 0) && !(e[0].offsetHeight > 0) ) {
				return;
			}
		}
		
		jQuery('#ptTimeSelectCntr')
			.css("display", "none")
			.removeClass()
			.css("width", "");
		if (!i) {
			i = $(".isPtTimeSelectActive");
		}
		if (i) {
			var opt = i.removeClass("isPtTimeSelectActive")
						.data("ptTimeSelectOptions");
			if (opt && opt.onClose) {
				opt.onClose(i);
			}
		}
	}
	return;
} /* END setTime() function */


jQuery.ptTimeSelect._doCheckMouseClick = function(ev){
	if (!$("#ptTimeSelectCntr:visible").length) {
		return;
	}
	if (   !jQuery(ev.target).closest("#ptTimeSelectCntr").length
        && jQuery(ev.target).not("input.isPtTimeSelectActive").length ){
		jQuery.ptTimeSelect.closeCntr();
	}
	
}/* jQuery.ptTimeSelect._doCheckMouseClick */


/***********************************************************************
 * METHOD: $(ele).ptTimeSelect()
 * 	Attaches a ptTimeSelect widget to each matched element. Matched
 * 	elements must be input fields that accept a values (input field).
 * 	Each element, when focused upon, will display a time selection 
 * 	popoup where the user can define a time.
 * 
 * PARAMS:
 * 
 * 	@param {OBJECT}	opt -	(Optional) An object with the options for
 * 							the time selection widget.
 * 
 * OPTIONS:
 * 
 * 	containerClass	-	String. A class to be assocated with the popup widget.
 * 						(default: none)
 * 	containerWidth	-	String. Css width for the container. (default: none)
 * 	hoursLabel		-	String. Label for the Hours. (default: Hours)
 * 	minutesLabel	-	String. Label for the Mintues. (default: Minutes)
 * 	setButtonLabel	-	String. Label for the Set button. (default: SET)
 * 	popupImage		-	String. The html element (ex. img or text) to be
 * 						appended next to each input field and that will display
 * 						the time select widget upon click.
 * 	zIndex			-	Int. Interger for the popup widget z-index.
 * 	onBeforeShow	-	Function. Function to be called before the widget is
 * 						made visible to the user. Function is passed 2 arguments:
 * 						1) the input field as a jquery object and 2) the popup
 * 						widget as a jquery object.
 * 	onClose			-	Function. Function to be called after closing the
 * 						popup widget. Function is passed 1 argument: the input
 * 						field as a jquery object.
 * 	onFocusDisplay	-	Boolean. True or False indicating if popup is auto
 * 						displayed upon focus of the input field. (default:true)
 * 
 * 
 * RETURNS:
 * 
 * 		- @return {object} jQuery
 * 
 * 
 * EXAMPLE:
 * 
 * 	|		$('#fooTime').ptTimeSelect();
 * 
 */
jQuery.fn.ptTimeSelect = function (opt) {
	return this.each(function(){
		if(this.nodeName.toLowerCase() != 'input') return;
		var e = jQuery(this);
		if (e.hasClass('hasPtTimeSelect')){
			return this;
		}
		var thisOpt = {};
		thisOpt = $.extend(thisOpt, jQuery.ptTimeSelect.options, opt);
		e.addClass('hasPtTimeSelect').data("ptTimeSelectOptions", thisOpt);
		
		//Wrap the input field in a <div> element with
		// a unique id for later referencing.
		if (thisOpt.popupImage || !thisOpt.onFocusDisplay) {
			var img = jQuery(
						'<span>&nbsp;</span><a href="javascript:" onclick="'
					+	'jQuery.ptTimeSelect.openCntr(jQuery(this).data(\'ptTimeSelectEle\'));">'
					+	thisOpt.popupImage + '</a>'
				)
				.data("ptTimeSelectEle", e);
			e.after(img);
		}
		if (thisOpt.onFocusDisplay){
			e.focus(function(){
				jQuery.ptTimeSelect.openCntr(this);
			});
		}
		return this;
	});
}/* End of jQuery.fn.timeSelect */


/***********************************************************************
 * SECTION: HTML INSERTED INTO DOM
 * 	The only html created on the page is the popup window widget. For
 * 	details on the structure of this element see
 * 	<jQuery.ptTimeSelect._ptTimeSelectInit()>
 * 
 */


