package iit.hdLims.sl.controller;

import iit.hdLims.sl.service.Sl06Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

@Controller
public class Sl06Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl06Service sl06Service;
}
