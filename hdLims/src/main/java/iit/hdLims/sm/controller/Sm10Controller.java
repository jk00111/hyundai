package iit.hdLims.sm.controller;

import iit.hdLims.sm.service.Sm10Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

@Controller
public class Sm10Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm10Service sm11Service;
}
