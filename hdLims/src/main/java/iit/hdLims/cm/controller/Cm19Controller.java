package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm19Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

@Controller
public class Cm19Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm19Service cm19Service;
}
