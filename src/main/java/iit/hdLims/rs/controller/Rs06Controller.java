package iit.hdLims.rs.controller;

import java.util.List;

import iit.hdLims.rs.service.Rs06Service;
import iit.hdLims.rs.vo.Rs05VO;
import iit.hdLims.util.CommonUtil;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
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
public class Rs06Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs06Service rs06Service;

	/**
	 * 배지검증일지 결재 화면 이동
	 * @return "/rs/rs0601M"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0601M.lims")
    public String rs0601M(Model model, Rs05VO rs05VO) throws Exception {
    	model.addAttribute("rs05VO", rs05VO);
        return "/rs/rs0601M";
    }
    /**
	 * 배지검증일지 결재 조회
	 * @return List<Rs05VO>
	 * @exception Exception
	 */
    @RequestMapping(value="rs/selectRsMdumDiarCnfmList.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<Rs05VO> selectRsMdumDiarCnfmList(Model model, @RequestBody Rs05VO rs05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return rs06Service.selectRsMdumDiarCnfmList(map);
    }
    /**
	 * 배지검증일지 결재
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="rs/updateRs0601McnfmLst.lims", method=RequestMethod.POST)
    @ResponseBody
    public int updateRs0601McnfmLst(Model model, @RequestBody Rs05VO rs05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return rs06Service.updateRs0601McnfmLst(map);
    }
}
