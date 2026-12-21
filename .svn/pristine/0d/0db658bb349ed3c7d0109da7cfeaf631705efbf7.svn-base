package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm06Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class Cm06Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm06Service cm06Service;
	
	/**
	 * 견적서선택 팝업
	 *
	 */
	 @RequestMapping(value="cm/cm0601P.lims")
	    public String cm0601P() throws Exception {
	    	return "/cm/pop/cm0601P";
	    }
}
