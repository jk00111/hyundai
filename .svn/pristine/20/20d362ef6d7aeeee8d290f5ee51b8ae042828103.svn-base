package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm05Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class Cm05Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm05Service cm05Service;
	
	/**
	 * 재검선택 팝업
	 *
	 */
	 @RequestMapping(value="cm/cm0501P.lims")
	    public String cm0501P() throws Exception {
	    	return "/cm/pop/cm0501P";
	    }
}
