package iit.hdLims.sl.controller;

import iit.hdLims.sl.service.Sl08Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

@Controller
public class Sl08Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl08Service sl08Service;
}
