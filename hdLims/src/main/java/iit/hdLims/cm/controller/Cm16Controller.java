package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm16Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

@Controller
public class Cm16Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm16Service cm16Service;
}
