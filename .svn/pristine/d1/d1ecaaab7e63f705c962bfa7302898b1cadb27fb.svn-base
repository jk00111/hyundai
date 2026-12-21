package iit.hdLims.om.controller;

import java.util.List;

import iit.hdLims.om.service.Om09Service;
import iit.hdLims.om.vo.Om01VO;
import iit.hdLims.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Om09Controller {

	@Autowired
	private Om09Service om09Service;

	/**
	 * 월마감 집계 화면 이동
	 * @return "[/om/om0901M"
	 * @exception Exception
	 */
    @RequestMapping("om/om0901M.lims")
    public String om0901M(Model model, Om01VO om01VO) throws Exception {
    	model.addAttribute("om01VO", om01VO);
        return "/om/om0901M";
    }
    /**
	 * 월마감 집계 조회
	 * @return List<Om01VO>
	 * @exception Exception
	 */
    @RequestMapping("om/selectOmMtlrMstMonthLst.lims")
    @ResponseBody
    public List<Om01VO> selectOmMtlrMstMonthLst(Model model, Om01VO om01VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om01VO);
        return om09Service.selectOmMtlrMstMonthLst(map);
    }
}
