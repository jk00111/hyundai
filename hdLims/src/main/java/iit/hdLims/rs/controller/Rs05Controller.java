package iit.hdLims.rs.controller;

import java.util.List;

import iit.hdLims.rs.service.Rs05Service;
import iit.hdLims.rs.vo.Rs01VO;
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
public class Rs05Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs05Service rs05Service;

	/**
	 * 배지제조 화면 이동
	 * @return "/rs/rs0501M"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0501M.lims")
    public String rs0101P(Model model, Rs05VO rs05VO) throws Exception {
    	model.addAttribute("rs05VO", rs05VO);
        return "/rs/rs0501M";
    }
    /**
	 * 배지 마스터 팝업 이동
	 * @return "/rs/pop/rs0501P"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0501P.lims")
    public String rs0501P(Model model, Rs05VO rs05VO) throws Exception {
    	model.addAttribute("rs05VO", rs05VO);
        return "/rs/pop/rs0501P";
    }
    /**
	 * 배지 마스터 팝업 조회
	 * @return List<Rs05VO>
	 * @exception Exception
	 */
    @RequestMapping("rs/selectRs0501Plist.lims")
    @ResponseBody
    public List<Rs05VO> selectRs0501Plist(Model model, Rs05VO rs05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return rs05Service.selectRs0501Plist(map);
    }
    /**
	 * 배지 마스터 팝업 저장
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0501Psave.lims")
    @ResponseBody
    public int rs0501Psave(Model model, Rs05VO rs05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return rs05Service.rs0501Psave(map);
    }
    /**
	 * 배지 제조 조회
	 * @return List<Rs05VO>
	 * @exception Exception
	 */
    @RequestMapping("rs/selectRs0501Mlist.lims")
    @ResponseBody
    public List<Rs05VO> selectRs0501Mlist(Model model, Rs05VO rs05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return rs05Service.selectRs0501Mlist(map);
    }
    /**
	 * 배지 제조 저장
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0501Msave.lims")
    @ResponseBody
    public int rs0501Msave(Model model, Rs05VO rs05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return rs05Service.rs0501Msave(map);
    }
    /**
	 * 배지 검증일지 팝업 이동
	 * @return "/rs/pop/rs0502P"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0502P.lims")
    public String rs0502P(Model model, Rs05VO rs05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs05VO);
    	if(map.get("mdumMakeIdx") != null && !"".equals(map.get("mdumMakeIdx"))) {
    		map = rs05Service.selectRsMdumDiar(map);
    	}
    	model.addAttribute("rs05VO", map);
        return "/rs/pop/rs0502P";
    }
    /**
	 * 배지 분석일지 상세 조회
	 * @return "List<Rs05VO>"
	 * @exception Exception
	 */
    @RequestMapping(value="rs/selectRsMdumDiarDtl.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<Rs05VO> selectRsMdumDiarDtl(Model model, @RequestBody Rs05VO rs05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return rs05Service.selectRsMdumDiarDtl(map);
    }
    /**
	 * 대조균주 팝업 이동
	 * @return "/rs/pop/rs0503P"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0503P.lims")
    public String rs0503P(Model model, Rs05VO rs05VO) throws Exception {
    	model.addAttribute("rs05VO", rs05VO);
        return "/rs/pop/rs0503P";
    }
    /**
	 * 대조균주(계대) 조회
	 * @return "List<Rs01VO>"
	 * @exception Exception
	 */
    @RequestMapping("rs/selectRs0503Plist.lims")
    @ResponseBody
    public List<Rs01VO> selectRs0503Plist(Model model, Rs01VO rs01VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs01VO);
        return rs05Service.selectRs0503Plist(map);
    }
    /**
	 * 배지제조 팝업 이동
	 * @return "/rs/pop/rs0504P"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0504P.lims")
    public String rs0504P(Model model, Rs05VO rs05VO) throws Exception {
    	model.addAttribute("rs05VO", rs05VO);
        return "/rs/pop/rs0504P";
    }
    /**
	 * 배지 분석일지 저장
	 * @return "int"
	 * @exception Exception
	 */
    @RequestMapping(value="rs/rs0502Psave.lims", method=RequestMethod.POST)
    @ResponseBody
    public int rs0502Psave(Model model, @RequestBody Rs05VO rs05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return rs05Service.rs0502Psave(map);
    }
    /**
	 * 배지 분석일지 승인여부 확인
	 * @return boolean
	 * @exception Exception
	 */
    @RequestMapping("rs/cofmRs0502P.lims")
    @ResponseBody
    public boolean cofmRs0502P(Model model, Rs05VO rs05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return rs05Service.cofmRs0502P(map);
    }
    /**
	 * 배지 분석일지 승인요청
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="rs/updateCofmRs0502P.lims", method=RequestMethod.POST)
    @ResponseBody
    public int updateCofmRs0502P(Model model, @RequestBody Rs05VO rs05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return rs05Service.updateCofmRs0502P(map);
    }
}
