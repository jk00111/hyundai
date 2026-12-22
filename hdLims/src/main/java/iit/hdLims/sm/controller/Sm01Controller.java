package iit.hdLims.sm.controller;

import iit.hdLims.sm.service.Sm01Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class Sm01Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm01Service sm01Service;

	/**
	 * 메뉴관리 화면 이동
	 * @return "/sm/sm01"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm01.lims")
    public String sm01() throws Exception {
        return "/sm/sm0101M";
    }

}
