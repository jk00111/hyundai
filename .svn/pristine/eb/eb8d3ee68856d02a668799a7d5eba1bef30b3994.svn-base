package iit.hdLims.ad.controller;

import iit.hdLims.ad.service.Ad04Service;
import iit.hdLims.ad.vo.Ad04VO;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class Ad04Controller {

	@Autowired
	private Ad04Service ad04Service;
	/**
	 * 분석일지 결재 화면 이동
	 * @return "/ad/ad0401M"
	 * @exception Exception
	 */
    @RequestMapping("ad/ad0401M.lims")
    public String ad0401M(Model model, Ad04VO ad04VO) throws Exception {
    	model.addAttribute("ad04VO", ad04VO);
        return "/ad/ad0401M";
    }
}
