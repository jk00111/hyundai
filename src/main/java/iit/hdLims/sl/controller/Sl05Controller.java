package iit.hdLims.sl.controller;

import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.cm.service.Cm01Service;
import iit.hdLims.sl.service.Sl05Service;
import iit.hdLims.sl.vo.Sl03VO;
import iit.hdLims.util.CommonUtil;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sl05Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl05Service sl05Service;
	
	@Autowired
	private Cm01Service Cm01Service;
	
	@RequestMapping("sl/sl0501M.lims")
    public String sl0501M(HttpServletRequest request, Model model, HashMap<String, Object> map) throws Exception {
		EgovMap egovMap = new EgovMap();
		model.addAttribute("itmGrpLst", Cm01Service.selectListItmGrp(egovMap));
        return "/sl/sl0501M";
    }
	
	 /**
	 * 시험 방법 저장
	 *
	 */
	@RequestMapping(value="sl/saveSlTestMthItem.lims", method=RequestMethod.POST)
	@ResponseBody
	public int saveSlTestMthItem(HttpServletRequest request, @RequestBody Sl03VO sl03VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sl03VO);
		return sl05Service.saveSlTestMthItem(egovMap);
	}
	
  /**
	 * 항목시험방법 조회
	 */
    @RequestMapping("sl/slTestMthSelectItm.lims")
	@ResponseBody
	public List<Sl03VO> slTestMthSelectItm(HttpServletRequest request, Sl03VO sl03VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(sl03VO);
		return sl05Service.slTestMthSelectItm(egovMap);
	}
}
