#!/usr/bin/env python3
"""
Main Orchestrator for Gallery Project AI Agents
Coordinates the director and all sub-agents
"""

import asyncio
import logging
import signal
import sys
from typing import Dict, List, Any
from pathlib import Path

# Import our agents
from agents.director import DirectorAgent
from agents.frontend_expert import FrontendExpertAgent

class AgentOrchestrator:
    def __init__(self):
        self.agents = {}
        self.director = None
        self.running = False
        self.logger = self._setup_logging()
        
    def _setup_logging(self):
        """Setup logging configuration"""
        logging.basicConfig(
            level=logging.INFO,
            format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
            handlers=[
                logging.FileHandler('agentuity.log'),
                logging.StreamHandler(sys.stdout)
            ]
        )
        return logging.getLogger("Orchestrator")
    
    async def initialize_agents(self):
        """Initialize all agents"""
        self.logger.info("Initializing AI Agent System...")
        
        # Initialize Director Agent
        self.director = DirectorAgent()
        self.agents["director"] = self.director
        
        # Initialize Frontend Expert Agent
        frontend_expert = FrontendExpertAgent()
        self.agents["frontend_expert"] = frontend_expert
        
        # Register sub-agents with director
        self.director.sub_agents = self.agents
        
        self.logger.info(f"Initialized {len(self.agents)} agents")
        
        # Initialize project
        await self.director.initialize_project({})
        
    async def start_agents(self):
        """Start all agents"""
        self.logger.info("Starting all agents...")
        
        # Create tasks for all agents
        agent_tasks = []
        for name, agent in self.agents.items():
            if hasattr(agent, 'run'):
                task = asyncio.create_task(agent.run())
                agent_tasks.append(task)
                self.logger.info(f"Started agent: {name}")
        
        # Wait for all agents to complete
        await asyncio.gather(*agent_tasks, return_exceptions=True)
    
    async def run(self):
        """Main orchestrator run loop"""
        try:
            # Initialize agents
            await self.initialize_agents()
            
            # Start agents
            await self.start_agents()
            
        except Exception as e:
            self.logger.error(f"Orchestrator error: {e}")
            raise
    
    def shutdown(self, signum, frame):
        """Graceful shutdown handler"""
        self.logger.info("Received shutdown signal, stopping agents...")
        self.running = False
        
        # Stop all agents gracefully
        for name, agent in self.agents.items():
            if hasattr(agent, 'stop'):
                try:
                    agent.stop()
                except Exception as e:
                    self.logger.error(f"Error stopping agent {name}: {e}")
        
        sys.exit(0)

async def main():
    """Main entry point"""
    orchestrator = AgentOrchestrator()
    
    # Setup signal handlers for graceful shutdown
    signal.signal(signal.SIGINT, orchestrator.shutdown)
    signal.signal(signal.SIGTERM, orchestrator.shutdown)
    
    try:
        await orchestrator.run()
    except KeyboardInterrupt:
        orchestrator.logger.info("Received keyboard interrupt, shutting down...")
    except Exception as e:
        orchestrator.logger.error(f"Fatal error: {e}")
        sys.exit(1)

if __name__ == "__main__":
    asyncio.run(main())
