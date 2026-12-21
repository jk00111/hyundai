package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm03Service;
import iit.hdLims.util.egov.file.EgovFormBasedFileVO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class Cm03Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm03Service cm03Service;

	/**
	 * @Method cm0301P
	 * @Date 2016. 5. 25.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 첨부파일 팝업
	 * @return String
	 */
	@RequestMapping(value="cm/cm0301P.lims")
    public String cm0301P(Model model, EgovFormBasedFileVO fileVO) throws Exception {
		model.addAttribute("fileVO", fileVO);
    	return "/cm/pop/cm0301P";
    }
	/**
	 * @Method cm0304P
	 * @Date 2016. 5. 25.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 첨부파일 팝업(dialog)
	 * @return String
	 */
	@RequestMapping(value="cm/cm0304P.lims")
    public String cm0304P(Model model, EgovFormBasedFileVO fileVO) throws Exception {
		model.addAttribute("fileVO", fileVO);
    	return "/cm/pop/cm0304P";
    }
	/**
	 * 자격증첨부파일 업로드 팝업
	 *
	 */
	 @RequestMapping(value="cm/cm0302P.lims")
	    public String cm0302P() throws Exception {
	    	return "/cm/pop/cm0302P";
	    }
	/**
	 * 경력첨부파일 업로드 팝업
	 *
	 */
	 @RequestMapping(value="cm/cm0303P.lims")
	    public String cm0303P() throws Exception {
	    	return "/cm/pop/cm0303P";
	    }

	 @RequestMapping(value="cm/cm0305P.lims")
	    public String cm0305P() throws Exception {
	    	return "/cm/pop/cm0305P";
	    }
}
